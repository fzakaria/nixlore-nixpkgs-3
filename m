From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build ghc7103Binary on musl
Date: Fri, 21 Sep 2018 01:45:26 +0000
Message-ID: <47095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47095
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to build a GHC 8.0.2 under musl, so that the GHC version used for static builds is consistent with the GHC version used for normal backend binaries. (This is from a reflex-platform project, which is why the GHC version is so old.)

### Steps to reproduce

This nix expression will fail to build:

```
(import (builtins.fetchTarball {
  url = "https://github.com/NixOS/nixpkgs/archive/18.09-beta.tar.gz";
  sha256 = "147xyn8brvkfgz1z3jbk13w00h6camnf6z0bz0r21g9pn1vv7sb0";
}) {}).pkgsMusl.haskell.packages.ghc7103Binary.ghc
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.133235.305f13d3d73 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133235.305f13d3d73, nixos-unstable-18.03pre124947.33a4de2941d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

## Observations

It appears that the `glibcDynLinker` musl fixes for [ghc821Binary](https://github.com/NixOS/nixpkgs/blob/e065779af185b07566b9bbc4d2fc2ea70fdf3856/pkgs/development/compilers/ghc/8.2.1-binary.nix) were never ported across to [ghc7103Binary](https://github.com/NixOS/nixpkgs/blob/fd7a6ea0aff44e90b999958c58cc3acc8579ae72/pkgs/development/compilers/ghc/7.10.3-binary.nix). If i port those fixes across (skipping the `--disable-ld-override` because that re-enables old default behaviour still in GHC 7.10.3), I get a segfault and at this point I am stuck.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47095
