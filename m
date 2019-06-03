From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS root breaks documentation.nixos.includeAllModules
Date: Mon, 03 Jun 2019 11:44:05 +0000
Message-ID: <62602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62602
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Having a ZFS root filesystem mount set _somehow_ breaks NixOS manual builds with `documentation.nixos.includeAllModules`.

### Steps to reproduce
```
nix-build '<nixpkgs/nixos>' --arg configuration ./minimal.nix -A config.system.build.manual --show-trace --no-out-link --builders ''
error: while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-html' at /nix/store/v3dq4c5n9w6cbfmgmadpdh28s2bdrzym-nixos-19.09pre181231.aa440d87866/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'manual-olinkdb' at /nix/store/v3dq4c5n9w6cbfmgmadpdh28s2bdrzym-nixos-19.09pre181231.aa440d87866/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-combined' at /nix/store/v3dq4c5n9w6cbfmgmadpdh28s2bdrzym-nixos-19.09pre181231.aa440d87866/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'generated-docbook' at /nix/store/v3dq4c5n9w6cbfmgmadpdh28s2bdrzym-nixos-19.09pre181231.aa440d87866/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'options-db.xml' at /nix/store/v3dq4c5n9w6cbfmgmadpdh28s2bdrzym-nixos-19.09pre181231.aa440d87866/nixos/pkgs/build-support/trivial-builders.nix:7:14:
in 'toFile': the file 'options.xml' cannot refer to derivation outputs, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/doc/manual/default.nix:80:16
```
`minimal.nix` contents:
```nix
{ config, lib, pkgs, ... }:
{
  fileSystems = {
    "/" = {
      fsType = "zfs";
    };
  };
  documentation.nixos = {
    enable = true;
    includeAllModules = true;
  };
}
```
This works fine if it is any mountpoint other than `/` (of the small set I tested, anyway :p), and any other `fsType` (ok, I admit, I only tried like four), or if `includeAllModules` is set to `false`. `nixpkgs` is `nixos-unstable` (`nixos-19.09pre181231.aa440d87866`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62602
