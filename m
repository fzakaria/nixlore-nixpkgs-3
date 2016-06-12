From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?haskell.packages.ghc801.ghcWithPackages_failed_with_"called_wit?= =?utf-8?q?hout_required_argument_=E2=80=98bin-package-db=E2=80=99"?=
Date: Sun, 12 Jun 2016 16:38:57 +0000
Message-ID: <16179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16179
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.packages.ghc801.ghcWithPackages` failed with "called without required argument ‘bin-package-db’"
### Steps to reproduce
```
>> nix-shell --argstr compiler ghc7103 --dry-run
these derivations will be built:
  /nix/store/q7jfynxjpr7f08349cdw761ggv1ypava-ghc-7.10.3.drv

>> nix-shell --argstr compiler ghc801 --dry-run --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘scrobblers’ at /Users/m/git/scrobblers/shell.nix:10:5:
while evaluating ‘ghcWithPackages’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/default.nix:60:27, called from /Users/m/git/scrobblers/shell.nix:3:9:
while evaluating ‘withPackages’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/default.nix:49:22, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/ha
skell-modules/default.nix:60:39:
while evaluating ‘callPackage’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/default.nix:47:26, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/has
kell-modules/default.nix:49:32:
while evaluating ‘callPackageWithScope’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/default.nix:41:42, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/develo
pment/haskell-modules/default.nix:47:32:
while evaluating ‘callPackageWith’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/customisation.nix:93:35, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/defaul
t.nix:41:49:
while evaluating ‘makeOverridable’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/customisation.nix:97:8:
while evaluating anonymous function at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:1:1, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib
/customisation.nix:56:12:
while evaluating ‘closePropagation’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:227:22, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/with-pa
ckages-wrapper.nix:40:57:
while evaluating ‘uniqList’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:158:14, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:227:29:
while evaluating ‘go’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:159:19, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:165:8:
while evaluating ‘innerClosePropagation’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:210:33, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/deprecated.nix:227:52:
while evaluating ‘callPackage’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/default.nix:47:26, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/has
kell-modules/hackage-packages.nix:108158:17:
while evaluating ‘callPackageWithScope’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/default.nix:41:42, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/develo
pment/haskell-modules/default.nix:47:32:
while evaluating ‘callPackageWith’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/customisation.nix:93:35, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/defaul
t.nix:41:49:
while evaluating ‘makeOverridable’ at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/lib/customisation.nix:97:8:
anonymous function at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3irpyz2-nixpkgs/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:108159:6 called without required argument ‘bin-package-db’, at /nix/store/jajfhbw5n35ajh5x2b26fyq2z3ir
pyz2-nixpkgs/nixpkgs/lib/customisation.nix:56:12

>> cat shell.nix
{ nixpkgs ? import <nixpkgs> {}, compiler ? "ghc7103" }: let
  inherit (nixpkgs) pkgs;
  ghc = pkgs.haskell.packages.${compiler}.ghcWithPackages( ps: with ps; [
    hdevtools doctest
  ]);
  cabal-install = pkgs.haskell.packages.${compiler}.cabal-install;
  pkg = (import ./default.nix { inherit nixpkgs compiler; });
in
  pkgs.stdenv.mkDerivation rec {
    name = pkg.pname;
    buildInputs = [ ghc cabal-install ] ++ pkg.env.buildInputs;
    shellHook = ''
      ${pkg.env.shellHook}
      export IN_WHICH_NIX_SHELL=${name}
      cabal configure --package-db=$NIX_GHC_LIBDIR/package.conf.d
    '';
  }
```
## Technical details
- System: OSX 10.11.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
>> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre83147.df89584"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16179
