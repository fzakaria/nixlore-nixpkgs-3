From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Talos Principle (steam) can't find Vulkan drivers
Date: Sun, 19 Mar 2017 14:15:56 +0000
Message-ID: <24056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24056
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Talos Principle fails to launch when configured to use its Vulkan renderer:
```
ERR:  Cannot set requested display mode 3840x2160: GfxAPI error: 
ERR:  Vulkan error: Cannot find a compatible Vulkan ICD!
```


### Steps to reproduce
1. Install The Talos Principle from steam.
2. Launch steam from a terminal.
3. Launch it and in GRAPHICS OPTIONS set RENDERER to VULKAN (BETA)
4. The game restarts and pops up a messagebox saying "Fatal error: Cannot set display mode". The terminal shows further information, including the message about being  unable to find an ICD.


## Technical details

* System: NixOS 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10
* services.xserver.videoDrivers = [ "nvidia" ];
* vulkan-loader is installed system-wide

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24056
