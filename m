From: "josephsdavid" <josephsdavid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia driver fails to build on linux kernels greater than 4.19
Date: Sun, 14 Apr 2019 22:29:12 +0000
Message-ID: <59529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59529
X-GitHub-Login: josephsdavid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Nvidia driver does not build with the lates linux kernel. It does build with kernel 4.19

### Steps to reproduce

In configuration.nix:

```nix
{ config, pkgs, ... }:
{
imports = [
  ./hardware-configuration.nix
  ];

boot.kernelPackages = pkgs.linuxPackages_latest;
services.xserver.videoDrivers = [ "nvidia" ];
system.stateVersion = "19.03";
}
```
## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172138.5c52b25283a, nixpkgs-19.09pre174594.0c0954781e2"`
 - channels(david): `"home-manager, nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/home/david/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59529
