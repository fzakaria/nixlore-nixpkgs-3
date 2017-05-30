From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Tue, 30 May 2017 17:59:58 +0000
Message-ID: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild` fails due to `nvidia_x11.persistenced` being null for legacy 304 driver:

"The option value 'environment.systemPackages.[34-entry 3]' in '/nix/var/nix/***/nvidia.nix' is not a package"

Thrown from https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L339

Enable driver:  `services.xserver.videoDrivers = [ "nvidiaLegacy304" ];`

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L59 (removing persistenced from the list enables the nixos-rebuild)
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/default.nix#L38 (which leads to `persistenced` to be null too)

It should be noted that the driver doesn't work on newer kernels anyway... search for nvidia and mtrr_add for details. Tried with 3.10 but seems to fail there too.

## Technical details

* System: (NixOS: 17.03)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26250
