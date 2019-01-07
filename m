From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iso: error nixos-install with nur packages
Date: Mon, 07 Jan 2019 17:46:24 +0000
Message-ID: <53582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53582
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Error nixos-install with nur packages
```
building the configuration in /mnt/etc/nixos/configuration.nix...
nix: src/libexpr/primops.cc:56: void nix::EvalState::realiseContext(const PathSet&): Assertion `store->isStorePath(ctx)' failed.
/run/current-system/sw/bin/nixos-install: line 99:  1531 Aborted                 nix build --out-link "$outLink" --store "$mountPoint" "${extraBuildFlags[@]}" --extra-substituters "$sub" -f '<nixpkgs/nixos>' system -I "nixos-config=$NIXOS_CONFIG"

```
### Steps to reproduce
Add to configuration
```
{ config, pkgs, fetchFromGitHub, ... }:
let
  nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") { inherit pkgs; };

in {
  environment = {
    systemPackages = with pkgs; [
      nur.repos.mypkgs
    ];
  };
}
```
and run
nixos-install --root /mnt

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 19.03.git.16413c0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-19.03.git.16413c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53582
