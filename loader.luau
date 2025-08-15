local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local rainbowEffects = {}

-- 対象判定関数
local function isEffect(obj)
    return obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
end

-- 対象追加
local function addEffect(obj)
    if isEffect(obj) then
        table.insert(rainbowEffects, obj)
    end
end

-- 最初にあるエフェクトを登録
for _, v in pairs(Workspace:GetDescendants()) do
    addEffect(v)
end

-- 新しく追加されたエフェクトを登録
Workspace.DescendantAdded:Connect(function(obj)
    addEffect(obj)
end)

-- 虹色更新（登録済みだけ回す）
RunService.RenderStepped:Connect(function()
    local hue = tick() % 5 / 5
    for i = #rainbowEffects, 1, -1 do
        local effect = rainbowEffects[i]
        if effect.Parent then
            effect.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHSV(hue, 1, 1)),
                ColorSequenceKeypoint.new(1, Color3.fromHSV((hue + 0.2) % 1, 1, 1))
            })
        else
            -- 親が消えたらリストから削除
            table.remove(rainbowEffects, i)
        end
    end
end)
