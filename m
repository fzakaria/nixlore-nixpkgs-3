From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 04:56:37 +0000
Message-ID: <73443.c554851339@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554851339
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that ghc865 fully built from source works without libz error, and as disabling my overlay can also get it pass, the culprit must reside in the way I crafted my overlay, and I further narrowed to two renamings, the 2 lines of comment starting with `# ***`:
```nix
# This is the Nix overlay to arm an experimental branch of GHC
# as the default compiler, together with the full Haskell package
# set (i.e. `haskellPackages`) with it.
#
# The compiler will be compiled from a source distribution, full
# source of the branch is at this repository:
#   https://gitlab.haskell.org/complyue/ghc/tree/ghc-8.6-ife
self: super:
let

  # mock the env at (<nixpkgs> + /pkgs/top-level/haskell-packages)
  callPackage = super.newScope {
    haskellLib = super.haskell.lib;
    overrides = super.pkgs.haskell.packageOverrides;
  };

  # the compiler
  compiler865ife = super.haskell.compiler.ghc865.overrideAttrs (oldAttrs: {

# use the official tarbal for reprod in
#   https://github.com/NixOS/nixpkgs/issues/73443
# src = super.fetchurl {
#   url = "https://downloads.haskell.org/~ghc/8.6.5/ghc-8.6.5-src.tar.xz";
#   sha256 = "0qg3zsmbk4rkwkc3jpas3zs74qaxmw4sp4v1mhsbj0a0dzls2jjd";
# };

    # *** either this rename will fail the build
    name = "${oldAttrs.name}-ife";

    src = super.fetchurl {
      # *** or this rename will fail the build
      name = "ghc-8.6.5-ife-src.tar.xz";
      url =
        "https://gitlab.haskell.org/complyue/ghc-ife-sdist/raw/master/ghc-8.6.5-src.tar.xz";
      sha256 = "0wf5v1ry3rlwhbsxlvka3qscdb4jz4jn7w3jckvwysh0fm1bavs5";
    };
  });


  # the package set
  haskellPackages865ife =
    callPackage (<nixpkgs> + /pkgs/development/haskell-modules) {
      buildHaskellPackages = super.buildPackages.haskell.packages.ghc865ife;
      ghc = compiler865ife;
      compilerConfig = callPackage (<nixpkgs>
        + /pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix) { };
    };

in {

  # put the compiler & package set to standard location
  haskell = super.haskell // {
    compiler = super.haskell.compiler // { ghc865ife = compiler865ife; };
    packages = super.haskell.packages // { ghc865ife = haskellPackages865ife; };
  };

  # make this the default Haskell package set
  haskellPackages = haskellPackages865ife;
  # well the default can still be further overridden by other overlays

}
```
the buildings for renamed official sdist and unrenamed custom sdist is still in progress, I'll post the result once they are built so I can test with them.

if you are interested to do the experiments I'm doing, this should get you a minimal working example:
```bash
cyue@cyuembpx:~$ mkdir /nix/issue73443
cyue@cyuembpx:~$ cd /nix/issue73443/
cyue@cyuembpx:/nix/issue73443$ cabal get websockets
Unpacking to websockets-0.12.6.1/
cyue@cyuembpx:/nix/issue73443$ curl -OL https://github.com/complyue/hadui/raw/nix/nixpkgs-overlays/ghc865ife-overlay.nix

cyue@cyuembpx:/nix/issue73443$ nix-shell -E 'with import <nixpkgs> {overlays=[(import ./ghc865ife-overlay.nix)];}; haskellPackages.shellFor {packages=p: [p.websockets];}'

[nix-shell:/nix/issue73443]$ cd websockets-0.12.6.1/
[nix-shell:/nix/issue73443/websockets-0.12.6.1]$ cabal v2-build
```
