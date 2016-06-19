From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.haskell.packages.ghc7103.vector-algorithms is not building
Date: Sun, 19 Jun 2016 16:25:05 +0000
Message-ID: <16343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16343
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.haskell.packages.ghc7103.vector-algorithms` is not building on current master (or in the nixos-unstable channel).

The package `pkgs.haskell.packages.ghc801.vector-algorithms`  does build, however.
### Steps to reproduce
```
nix-build . -A pkgs.haskell.packages.ghc7103.vector-algorithms
```
Leads to
```
Setup: At least the following dependencies are missing:
mtl -any, mwc-random -any
```
These dependencies seem to be needed for benchmarking only.
## Technical details
- System:
  NixOS 16.03.909.f199be0 (Emu)
  (but same thing on other systems)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  master & nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16343
