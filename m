From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.shellFor ignores setup-depends
Date: Sun, 14 Oct 2018 20:35:17 +0000
Message-ID: <48435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48435
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.shellFor` does not include dependencies that are only listed in the `setup-depends` field in the cabal file. This can cause build failures due to missing dependencies.

### Steps to reproduce

Create the following Cabal file `test.cabal`:
```
name: test
version: 0.1.0.0
license: BSD3
build-type: Custom

custom-setup
  setup-depends:
      base >= 4.11 && <4.12
    , Cabal >=1.10
    , cabal-doctest

library
  build-depends:
      base >=4.11 && <4.12
    --, cabal-doctest
```
Create the following Nix shell `shell.nix`:
```
let
  nixpkgs = builtins.fetchTarball {
    name = "nixpkgs-unstable";
    url = "https://github.com/nixos/nixpkgs-channels/archive/c65da8b5111b0b78a8cdd021bf90ffc3f4d11bcb.tar.gz";
    sha256 = "1zrhrclc3vh3s9f5swysrmsffnhw4j0q4r8ylvnsa1sdk5cc61sf";
  };
  haskellOverlay = self: super: {
    haskellPackages = super.haskellPackages.override (hpold: {
      overrides = super.lib.composeExtensions
        (hpold.overrides or (_: _: {}))
        (self: super: {
          test = super.callCabal2nix "test" ./. {};
        })
      ;
    });
  };
  pkgs = import nixpkgs {
    config = {};
    overlays = [ haskellOverlay ];
  };
in
with pkgs;
haskellPackages.shellFor {
  packages = hp: with hp; [ test ];
  nativeBuildInputs = [ cabal-install ];
}
```
Execute the following command to verify that the `setup-depends` dependency `cabal-doctest` is missing:
```
$ nix-shell --pure --run 'ghc-pkg list cabal-doctest'
/nix/store/g5ggsbqkwqiiq3qkpw8ji42axrna117y-ghc-8.4.3/lib/ghc-8.4.3/package.conf.d
    (no packages)
```
In the cabal file uncomment the `library` `build-depends` line for `cabal-doctest` and then verify that the dependency becomes available:
```
$ nix-shell --pure --run 'ghc-pkg list cabal-doctest'
/nix/store/a0mn58qh75jycwshvrl3jb3jfrrkp1wj-ghc-8.4.3-with-packages/lib/ghc-8.4.3/package.conf.d
    cabal-doctest-1.0.6
```
The expected behavior is that `cabal-doctest` should be available in the Nix shell even if it is only listed under `setup-depends`.

The issue seems to lie with `shellFor` and not `cabal2nix` as `cabal2nix` correctly adds `cabal-doctest` to `setupHaskellDepends` in the generated Nix expression (after adding `cabal2nix` to the Nix shell):
```
$ nix-shell --pure --run 'cabal2nix ./.'
{ mkDerivation, base, Cabal, cabal-doctest, stdenv }:
mkDerivation {
  pname = "test";
  version = "0.1.0.0";
  src = ./.;
  setupHaskellDepends = [ base Cabal cabal-doctest ];
  libraryHaskellDepends = [ base ];
  doHaddock = false;
  license = stdenv.lib.licenses.bsd3;
}
```
## Technical details
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.65, NixOS, 18.03.133126.4df3426f5a5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133126.4df3426f5a5"`
 - channels(aj): `"unstable-19.03pre154023.89b618771ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48435
