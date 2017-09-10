From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_39.stdenv cannot find libstdc++
Date: Sun, 10 Sep 2017 13:42:24 +0000
Message-ID: <29204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29204
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In Nixpkgs 17.09, `clang++` 3.9 cannot find libstdc++ headers:
```
$ nix-build -E 'with import <nixpkgs> {}; llvmPackages_39.stdenv.mkDerivation { name = "foo"; buildCommand = "echo \"#include <vector>\" > foo.cc; clang++ -c foo.cc -o $out"; }' -I nixpkgs=channel:nixos-17.09
these derivations will be built:
  /nix/store/m6cngdi7krryn25cm7bvgildpkjmi7bv-foo.drv
building path(s) '/nix/store/9c9dpbpdbkvpn1m8f6pgqzpygsxacw2j-foo'
building '/nix/store/m6cngdi7krryn25cm7bvgildpkjmi7bv-foo.drv'...
foo.cc:1:10: fatal error: 'vector' file not found
#include <vector>
         ^
1 error generated.
builder for '/nix/store/m6cngdi7krryn25cm7bvgildpkjmi7bv-foo.drv' failed with exit code 1
error: build of '/nix/store/m6cngdi7krryn25cm7bvgildpkjmi7bv-foo.drv' failed
```
This does work correctly with Clang 4.0 in 17.09, or Clang 3.9 in 17.03.

Setting `NIX_DEBUG=1` shows that the cc-wrapper is not adding the appropriate `-B` flags pointing to libstdc++ in gcc.

### Steps to reproduce

See above.

## Technical details

* System: NixOS 17.03
* Nix version: 1.12pre
* Nixpkgs version: 17.09beta285.b50193f0ca
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29204
