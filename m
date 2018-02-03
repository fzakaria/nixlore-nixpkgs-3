From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS/darwin 'dyld: Library not loaded' for dependency - meson issue with pkgconfig and rpath
Date: Sat, 03 Feb 2018 01:37:37 +0000
Message-ID: <34545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34545
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building my project [memorywell](https://github.com/siriobalmelli/memorywell/tree/sirio), using [this derivation (in the repo itself)](https://github.com/siriobalmelli/nonlibc/blob/master/default.nix).

This builds on:
- any Linux machine, including Travis
- my macOS 10.11 box

This fails on Travis CI (macOS 10.12), giving a `dyld: Library not loaded` looking for the dependency `nonlibc`.

### Reproduce working on macOS 10.11

On my local OS X machine, this works:
```bash
cd ~
git clone https://github.com/siriobalmelli/nonlibc.git
git clone --branch=sirio https://github.com/siriobalmelli/memorywell.git
cd memorywell
nix-build -I ~
```
**Note** the dependency [nonlibc](https://github.com/siriobalmelli/nonlibc) cloned in `~` (please don't yell about this, I'm still poking to figure out the best workflow).

### Reproduce broken on macOS 10.12/Travis

[This](https://github.com/siriobalmelli/memorywell/blob/sirio/.travis.yml) is the Travis build recipe (also in the repo) which fails.

**Note** these links are against the `sirio` branch: the [Travis file in the master branch](https://github.com/siriobalmelli/memorywell/blob/master/.travis.yml) passes `--arg dep_type \"static\"` to `nix-build` so that the `nonlibc` dependency is built statically and I get a pretty green sticker on my project website.

The error on Travis:
```bash
dyld: Library not loaded: @rpath/libnonlibc.dylib
  Referenced from: /private/tmp/nix-build-memorywell.drv-0/memorywell/build/test/WELL_DO_CAS
  Reason: image not found
```
### notes

- The `nonlibc` derivation is in `buildInputs` ... which according to documentation means it SHOULD be available during runtime, yes? All other tooling is in `nativeBuildInputs`.
- Tried moving the tests to `installCheckPhase`
- Tried adding `export LD_DYLD_PATH=$out:$LD_DYLD_PATH`
- Tried adding `export DYLD_LIBRARY_PATH=$out:$DYLD_LIBRARY_PATH` (documentation is unclear on which is correct?).
- Static linking to `nonlibc` works well (see note re: master branch above)

## Technical details

Travis details:
```bash
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre126798.42b9b8f7c86"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
My own machine details:
```bash
 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre120393.eac38d0b1e"`
 - channels(siriobalmelli): `"nixpkgs-18.03pre126020.931a0b8be80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Travis build logs: <https://travis-ci.org/siriobalmelli/memorywell/branches>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34545
