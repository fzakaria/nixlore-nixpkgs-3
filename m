From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson: cross-compilation breaks when not using callPackage
Date: Sun, 01 Sep 2019 11:30:56 +0000
Message-ID: <67880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67880
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cross-compilation will break for derivations that depend on Meson unless wrapped in `callPackage`. Derivations that use `callPackage` work fine.

**To Reproduce**

Create `default.nix`:
```
let
  pkgs = (import <nixpkgs> {}).pkgsCross.musl64;
in

with pkgs;

stdenv.mkDerivation {
  name = "example";
  nativeBuildInputs = [ meson ninja ];
}
```
Run `nix-build`. It will fail with:
```
error: attribute 'targetPlatform' missing, at /nix/store/jc62lsfijc5qab87yrbi6aag67jd0lr8-source/pkgs/development/tools/build-managers/meson/default.nix:82:17
```
Which points to: https://github.com/NixOS/nixpkgs/blob/8de795e22f026a75fceecd1792ced68cbf046e45/pkgs/development/tools/build-managers/meson/default.nix#L82

**Expected behavior**

If you modify `default.nix` to wrap derivation in `callPackage`, like this, you can successfully cross-compile a package that depends on Meson:
```
let
  pkgs = (import <nixpkgs> {}).pkgsCross.musl64;
in

with pkgs;

callPackage ({ stdenv, fetchFromGitHub, meson, ninja }: stdenv.mkDerivation {
  name = "example";
  # This can be any Meson project, providing one without deps as an example:
  src = fetchFromGitHub {
    owner = "transumption-unstable";
    repo = "subnetgen";
    rev = "f386dacfb54db2302c0b6905edfd486e94adf42c";
    sha256 = "0szsmzgsrkkm56d37qp9inj06ik71hkn64fnims2wjn9izk3fpq2";
  };
  nativeBuildInputs = [ meson ninja ];
}) {}
```
**Additional context**

Seems that `targetPackages.stdenv.targetPlatform` is missing for `pkgsCross.*` unless using `callPackage`. I wonder if it's always true that `stdenv.targetPlatform == targetPackages.stdenv.targetPlatform`.

**Metadata**

Reproducible in the latest `nixos-unstable`:
```nix
import (fetchTarball {
  url = "https://github.com/NixOS/nixpkgs/tarball/8d1510abfb592339e13ce8f6db6f29c1f8b72924";
  sha256 = "0i4jscq2qy2vn9kr8ix9gr8ncf9dss24y09jrqhlpcpryi4i98dc";
})
```
Maintainer information:
```yaml
attribute: meson
module:
```
cc @jtojnar @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67880
