From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.resolutions does not apply in qemu VMs
Date: Mon, 12 Sep 2016 00:45:17 +0000
Message-ID: <18523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18523
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've got a test setup that runs:
```
nix-build -I nixpkgs=~/nixpkgs -I nixos-config=./test/test-config.nix '<nixpkgs/nixos>' -A vm
./result/bin/run-machine-test-vm
```
The test-config.nix sets the option `services.xserver.resolutions` to a supported resolution but the generated X config does not contain the resolution. The `services.xserver.virtualScreen` _does_ add things to the X config, but does not change anything.

I can switch to my requested resolution in the virtual machine via xrandr, so I don't think it's a resolution support issue.
### Steps to reproduce

basic.nix:
```
{ config, pkgs, lib, ... }:
{

  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.windowManager.default = "i3";
  services.xserver.displayManager.slim.enable = true;
  services.xserver.displayManager.auto.enable = true;
  services.xserver.displayManager.auto.user = "root";
  services.xserver.resolutions = { x = 1680; y = 1050; };
  services.xserver.virtualScreen = { x = 1680; y = 1050; };

  virtualisation.memorySize = 1024;
  virtualisation.qemu.options = [ "-full-screen -sdl" ];

  networking.hostName = "basic-test";

  system.stateVersion = "16.03";
}
```
Commands:
```
  $ nix-build -I nixpkgs=path-to-nixpkgs \
                   -I nixos-config=./basic.nix \
                    '<nixpkgs/nixos>' -A vm
  $ ./result/bin/run-basic-test-vm
```
Result is an X11 setup with 1024x768 as the resolution, instead of what has been set in `services.xserver.resolutions`.
## Technical details
- Host System: 16.03.1287.6ac7ffd
- Host Nix version: nix-env (Nix) 1.11.2
- Host Nixpkgs version: 16.03.1287.6ac7ffd

Tested nixpkgs=... for:
- no nixpkgs, using 16.03.1287.6ac7ffd directly.
- release-16.03 revision a8e0739 (16.03pre-git).
- release-16.09 revision dccf8c5 (16.09pre-git).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18523
