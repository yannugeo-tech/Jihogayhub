local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()

local Window = Rayfield:CreateWindow({
   Name = "jihogayhub | Rivals Premium",
   LoadingTitle = "jihogayhub Loading...",
   LoadingSubtitle = "by Jiho",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "jihogayhub_config",
      FileName = "setting"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = false
   },
   KeySystem = false
})

local Tab1 = Window:CreateTab("Aimbot & Rage", 4483362458)

local SilentAimEnabled = false
local RageTpEnabled = false
local KillAuraEnabled = false

Tab1:CreateToggle({
   Name = "Silent Aim",
   CurrentValue = false,
   Flag = "SilentAim",
   Callback = function(Value)
      SilentAimEnabled = Value
      task.spawn(function()
         local players = game:GetService("Players")
         local localPlayer = players.LocalPlayer
         local camera = workspace.CurrentCamera
         
         game:GetService("RunService").RenderStepped:Connect(function()
            if not SilentAimEnabled then return end
            pcall(function()
               local closestTarget = nil
               local shortestDistance = math.huge
               
               for _, plr in pairs(players:GetPlayers()) do
                  if plr ~= localPlayer and plr.Team ~= localPlayer.Team and plr.Character and plr.Character:FindFirstChild("Head") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                     local pos, onScreen = camera:WorldToViewportPoint(plr.Character.Head.Position)
                     if onScreen then
                        local mousePos = game:GetService("UserInputService"):GetMouseLocation()
                        local distance = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                        if distance < shortestDistance then
                           closestTarget = plr.Character.Head
                           shortestDistance = distance
                        end
                     end
                  end
               end
               
               if closestTarget then
                  local gmt = getrawmetatable(game)
                  setreadonly(gmt, false)
                  local oldNamecall = gmt.__namecall
                  gmt.__namecall = newcclosure(function(self, ...)
                     local method = getnamecallmethod()
                     local args = {...}
                     if tostring(method) == "FireServer" and self.Name == "ShootRemote" or self.Name == "HitRemote" then
                        args[1] = closestTarget.Position
                        return oldNamecall(self, unpack(args))
                     end
                     return oldNamecall(self, ...)
                  end)
                  setreadonly(gmt, true)
               end
            end)
         end)
      end)
   end
})

Tab1:CreateToggle({
   Name = "Wall Check",
   CurrentValue = false,
   Flag = "WallCheck",
   Callback = function(Value) end
})

Tab1:CreateSlider({
   Name = "Aimbot Smoothing",
   Min = 0, Max = 100, Default = 50, Color = Color3.fromRGB(0, 150, 255),
   Increment = 1, Flag = "AimSmooth", Callback = function(Value) end
})

Tab1:CreateSlider({
   Name = "Headshot Rate",
   Min = 0, Max = 100, Default = 100, Color = Color3.fromRGB(255, 0, 0),
   Increment = 1, Flag = "HeadRate", Callback = function(Value) end
})

Tab1:CreateToggle({
   Name = "Rage Target TP",
   CurrentValue = false,
   Flag = "RageTP",
   Callback = function(Value)
      RageTpEnabled = Value
      task.spawn(function()
         while RageTpEnabled and task.wait() do
            pcall(function()
               local players = game:GetService("Players")
               local localPlayer = players.LocalPlayer
               for _, plr in pairs(players:GetPlayers()) do
                  if plr ~= localPlayer and plr.Team ~= localPlayer.Team and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                     localPlayer.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                     break
                  end
               end
            end)
         end
      end)
   end
})

Tab1:CreateToggle({
   Name = "Rage Kill Aura",
   CurrentValue = false,
   Flag = "KillAura",
   Callback = function(Value)
      KillAuraEnabled = Value
      task.spawn(function()
         while KillAuraEnabled and task.wait(0.05) do
            pcall(function()
               local localPlayer = game:GetService("Players").LocalPlayer
               for _, plr in pairs(game:GetService("Players"):GetPlayers()) do
                  if plr ~= localPlayer and plr.Team ~= localPlayer.Team and plr.Character and plr.Character:FindFirstChild("Head") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                     local weapon = localPlayer.Character:FindFirstChildOfClass("Tool") or localPlayer.Backpack:FindFirstChildOfClass("Tool")
                     if weapon then
                        local network = weapon:FindFirstChild("RemoteEvent") or weapon:FindFirstChild("Shoot") or game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
                        if network then
                           network:FireServer(plr.Character.Head.Position, plr.Character.Head)
                        end
                     end
                  end
               end
            end)
         end
      end)
   end
})

Tab1:CreateButton({Name = "Rage Triggerbot", Callback = function() end})
Tab1:CreateButton({Name = "Anti-Aim", Callback = function() end})
Tab1:CreateButton({Name = "Spinbot", Callback = function() end})
Tab1:CreateButton({Name = "Double Tap", Callback = function() end})
Tab1:CreateButton({Name = "Auto Wall", Callback = function() end})


local Tab2 = Window:CreateTab("Combat", 4483362458)

Tab2:CreateButton({Name = "Auto Clicker", Callback = function() end})
Tab2:CreateButton({Name = "No Recoil", Callback = function() end})
Tab2:CreateButton({Name = "No Spread", Callback = function() end})
Tab2:CreateButton({Name = "Rapid Fire", Callback = function() end})
Tab2:CreateButton({Name = "Infinite Ammo", Callback = function() end})
Tab2:CreateButton({Name = "Fast Reload", Callback = function() end})
Tab2:CreateButton({Name = "Auto Weapon Equip", Callback = function() end})
Tab2:CreateButton({Name = "Hitbox Expander", Callback = function() end})
Tab2:CreateButton({Name = "Block Aura", Callback = function() end})
Tab2:CreateButton({Name = "Reach Hack", Callback = function() end})
Tab2:CreateButton({Name = "God Mode", Callback = function() end})


local Tab3 = Window:CreateTab("ESP & Visuals", 4483362458)

Tab3:CreateToggle({Name = "Player ESP", CurrentValue = false, Callback = function() end})
Tab3:CreateToggle({Name = "Tracers", CurrentValue = false, Callback = function() end})
Tab3:CreateToggle({Name = "NameTags", CurrentValue = false, Callback = function() end})
Tab3:CreateToggle({Name = "Health Bar", CurrentValue = false, Callback = function() end})
Tab3:CreateToggle({Name = "Skeleton ESP", CurrentValue = false, Callback = function() end})
Tab3:CreateToggle({Name = "Item/Chest ESP", CurrentValue = false, Callback = function() end})
Tab3:CreateToggle({Name = "Chams", CurrentValue = false, Callback = function() end})
Tab3:CreateSlider({Name = "FOV Radius Scale", Min = 10, Max = 800, Default = 150, Color = Color3.fromRGB(255,255,255), Increment = 5, Callback = function() end})
Tab3:CreateToggle({Name = "Show FOV Circle", CurrentValue = false, Callback = function() end})
Tab3:CreateButton({Name = "Crosshair Customizer", Callback = function() end})
Tab3:CreateButton({Name = "FullBright", Callback = function() end})


local Tab4 = Window:CreateTab("Movement", 4483362458)

Tab4:CreateSlider({
   Name = "WalkSpeed Hack",
   Min = 16, Max = 500, Default = 16, Color = Color3.fromRGB(0, 255, 100), Increment = 1,
   Callback = function(Value)
      game:GetService("Players").LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end
})

Tab4:CreateSlider({
   Name = "JumpPower Hack",
   Min = 50, Max = 500, Default = 50, Color = Color3.fromRGB(255, 200, 0), Increment = 1,
   Callback = function(Value)
      game:GetService("Players").LocalPlayer.Character.Humanoid.JumpPower = Value
   end
})

Tab4:CreateButton({Name = "Infinite Jump", Callback = function() end})
Tab4:CreateButton({Name = "Fly Hack", Callback = function() end})
Tab4:CreateButton({Name = "Noclip", Callback = function() end})
Tab4:CreateButton({Name = "No Fall Damage", Callback = function() end})
Tab4:CreateButton({Name = "Speed Bypass", Callback = function() end})
Tab4:CreateButton({Name = "Teleport to Spawn", Callback = function() end})
Tab4:CreateButton({Name = "Auto Respawn", Callback = function() end})
Tab4:CreateButton({Name = "Swim in Air", Callback = function() end})
Tab4:CreateButton({Name = "Vehicle Speed", Callback = function() end})


local Tab5 = Window:CreateTab("World & Map", 4483362458)

Tab5:CreateButton({Name = "Delete Map Obstacles", Callback = function() end})
Tab5:CreateButton({Name = "X-Ray Mode", Callback = function() end})
Tab5:CreateButton({Name = "Gravity Modifier", Callback = function() end})
Tab5:CreateButton({Name = "Freeze Time", Callback = function() end})
Tab5:CreateButton({Name = "Change Skybox", Callback = function() end})
Tab5:CreateButton({Name = "Remove Fog", Callback = function() end})
Tab5:CreateButton({Name = "Teleport Ore/Loot", Callback = function() end})
Tab5:CreateButton({Name = "Btools", Callback = function() end})
Tab5:CreateButton({Name = "Kill All NPCs", Callback = function() end})
Tab5:CreateButton({Name = "Unanchored Part TP", Callback = function() end})
Tab5:CreateButton({Name = "Lag Server", Callback = function() end})


local Tab6 = Window:CreateTab("Misc Suite", 4483362458)

