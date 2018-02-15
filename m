From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: radeon icd and libvulkan_radeon not in the drivers derivation
Date: Thu, 15 Feb 2018 16:25:57 +0000
Message-ID: <35010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35010
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I install `mesa_noglu` I would expect the radeon vulkan drivers to be included by default. The source code also seems to say this:

https://github.com/NixOS/nixpkgs/blob/dd57c6379333b3e841b947786b14d5cd586f8c4a/pkgs/development/libraries/mesa/default.nix#L47

but when I look in the derivation output,  only `libvulkan_intel` and  `share/vulkan/icd.d/intel_icd.x86_64.json` are created.   Mesa usually also builds `libvulkan_radeon` and `share/vulkan/icd.d/radeon_icd.json`

### Steps to reproduce
1. Go on a machine with a ryzen CPU and a Radeon GPU ( Though probably not neccessery, the vulkan radeon driver should always be built according to the nix derivation)

2. This will fail:
```
nix-shell -p mesa_noglu vulkan-loader --run "vulkaninfo"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35010
