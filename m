From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell Package hmatrix-gsl does not build on OSX
Date: Thu, 04 Jan 2018 19:19:29 +0000
Message-ID: <33432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33432
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Haskell Package hmatrix-gsl does not build on OSX

### Steps to reproduce

I am trying to build hmatrix-gsl: https://github.com/albertoruiz/hmatrix.

My default.nix (created using `cabal2nix`) is
```
{ nixpkgs ? import <nixpkgs> {}, compiler ? "default", doBenchmark ? false }:

let

  inherit (nixpkgs) pkgs;

f = { mkDerivation, array, base, gsl, hmatrix, process, random, stdenv, vector }:

mkDerivation {
  pname = "hmatrix-gsl";
  version = "0.18.0.1";
  src = ./.;
  libraryHaskellDepends = [
    array base hmatrix process random vector
  ];
  librarySystemDepends = [ gsl ];
  libraryPkgconfigDepends = [ gsl ];
  homepage = "https://github.com/albertoruiz/hmatrix";
  description = "Numerical computation";
  license = "GPL";
};

  haskellPackages = if compiler == "default"
                       then pkgs.haskellPackages
                       else pkgs.haskell.packages.${compiler};

  variant = if doBenchmark then pkgs.haskell.lib.doBenchmark else pkgs.lib.id;

  drv = variant (haskellPackages.callPackage f {});

in

  if pkgs.lib.inNixShell then drv.env else drv
```
I do `nix-shell .` and `~/.local/bin/stack build`

But
```
    Configuring hmatrix-gsl-0.18.0.1...
    Cabal-simple_mPHDZzAJ_1.24.2.0_ghc-8.0.2: The pkg-config package 'gsl' is
    required but it could not be found.
```
There is a `gsl.pc` file:
```
find /nix -type f -name gsl.pc
/nix/store/jl2s9xb0434pdmjvs926afi37klpjhqc-gsl-2.4/lib/pkgconfig/gsl.pc
```
but `pkg-config` is looking in the wrong place
```
pkg-config --variable pc_path pkg-config
/nix/store/wyyw13b7rslgvjdk5xnq93jwlaig3gxb-pkg-config-0.29.2/lib/pkgconfig:/nix/store/wyyw13b7rslgvjdk5xnq93jwlaig3gxb-pkg-config-0.29.2/share/pkgconfig
```
## Technical details
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixpkgs-18.03pre122117.14df60d0db9"`
 - channels(dom): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33432
