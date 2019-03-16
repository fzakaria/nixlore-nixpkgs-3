From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan applications no longer work
Date: Sat, 16 Mar 2019 22:15:58 +0000
Message-ID: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Ever since I updated to `19.09pre172943.da1a2b1eeaf (Loris)`, none of my Vulkan-rendered applications will render anything. Last known working version was `19.03pre169108.36f31600749 (Koi)`. The following are the results of my "tests", both in Loris and Koi.

| Program | Loris | Koi |
| --- | --- | --- |
| DotA 2 run with parameter `-vulkan` | Gets stuck on the gray pre-loading screen after setting the hardware cursor | Works flawlessly |
| DotA 2 run with the vanilla OpenGL renderer | Works flawlessly | Works flawlessly |
| The Elder Scrolls Online, via Proton with DXVK (Vulkan), any Proton version | Music plays, but doesn't render anything. The game runs, but doesn't seem to react to input | Works flawlessly |
| The Elder Scrolls Online, via Proton with WINED3D (OpenGL), Proton 3.16-8 | Runs with a few graphical glitches | Runs with the same graphical glitches |
| Dolphin Emulator with Vulkan backend | First time looked like it was about to render something, but the textures were corrupted and stopped updating the frame soon afterwards | Doesn't seem to work, even in the older version |
| RetroArch with Vulkan backend | Renders the "wave" in the background of RetroArch's launcher over a black window. It stops rendering soon afterwards | Works flawlessly |
| RetroArch with OpenGL backend | It seems not even the OpenGL background works in the latest version. Doesn't have quite the same "frame freeze" as with the Vulkan engine, but for all intents and purposes it is the same behaviour | Works flawlessly |

I am not quite sure Vulkan is the culprit here, as Dolphin never worked with the Vulkan backend in my configuration, and neither does RetroArch work at all in Loris, but I suspect the issue is indeed with Vulkan, or at the very least, the Mesa drivers, which updated from 18.3.1 to 18.3.4 in that time period. LLVM also made the jump to 7.0.1 from 6.0.1 in that time period.

If you can think of any other Vulkan tests I can run (preferably in the Nix repositories), please let me know.

## Technical details
- Linux 4.14.98, 4.14.106 in Loris.
- AMD R9 380 with amdgpu drivers.
- Mesa 18.3.1 in Koi, 18.3.4 in Loris.
- RetroArch 1.7.5 in both generations.
- i3 WM 4.16.1 in both generations.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57770
