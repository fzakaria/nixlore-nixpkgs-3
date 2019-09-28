From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix-daemon: Prevent network warning when checking config
Date: Sat, 28 Sep 2019 16:10:31 +0000
Message-ID: <69868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69868
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since version 2.3 (https://github.com/NixOS/nix/pull/2949 which was
cherry-picked to master) Nix issues a warning when --no-net wasn't
passed and there is no network interface. This commit adds the --no-net
flag to the nix.conf check such that no warning is issued.

For reference, the warning is
```
warning: you don't have Internet access; disabling some network-dependent features
```
This is a purely cosmetic change.

Ping @edolstra @volth

###### Things done

- [x] Checked with `nix-build nixos -A 'config.environment.etc."nix/nix.conf".source'` that no warning is issued anymore
- [x] Checked with `nix-build nixos -A 'config.environment.etc."nix/nix.conf".source' --arg configuration '{ pkgs, ... }: { nix.package = pkgs.nix.overrideAttrs (old: rec { name = "nix-${version}"; version = "2.2.2"; src = pkgs.fetchurl { url = "https://nixos.org/releases/nix/${name}/${name}.tar.xz"; sha256 = "f80a1b4f9837a8d33209f0b7769d5038335459ff4303eccf3e9217a9eca8594c"; }; }); }'` that an version <2.3 still works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69868
base-commit: 1f56d679f4012a906b9288c27ab4ff4de1405ee3
