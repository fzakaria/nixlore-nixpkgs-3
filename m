From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Thu, 16 May 2019 00:37:12 +0000
Message-ID: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For my work on [static-haskell-nix](https://github.com/nh2/static-haskell-nix) I need an overlay that has both `.so` files and `.a` files.

This is because I need `.a`s for linking Haskell exes statically, but `.so` files for executing TemplateHaskell.

Right now `pkgsStatic` not only adds `.a` files, but also disables `.so` files:

* [`makeStaticBinaries` and `makeStaticLibraries`](https://github.com/NixOS/nixpkgs/blob/7e6a411c7e5f84cb2ff35c4bdb8e333a387901f3/pkgs/stdenv/adapters.nix#L32-L64) set `--disable-shared`
* `static.nix` [uses those](https://github.com/NixOS/nixpkgs/blob/7e6a411c7e5f84cb2ff35c4bdb8e333a387901f3/pkgs/top-level/static.nix#L34-L38)
* `static.nix` [disables shared Haskell libs that TH needs](https://github.com/NixOS/nixpkgs/blob/7e6a411c7e5f84cb2ff35c4bdb8e333a387901f3/pkgs/top-level/static.nix#L49)

## Proposal

I think we should have the following stack of overlays:
```
pkgsMusl <- pkgsStatic <- pkgsStaticOnly
```
* `pkgsMusl` is what it is now: All packages using musl libc
* `pkgsStatic` should be the one that has `.a` files added to all libraries (in addition to `.so` files), and all binaries (including Haskell ones) linked statically where possible
* `pkgsStaticOnly` should be what `pkgsStatic` is now: Having only static libraries and binaries, getting rid of `.so` files.

---

CC @matthewbauer @Ericson2314 @dtzWill @nmattia

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61575
