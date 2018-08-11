From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add example on haskellPackages overlay
Date: Sat, 11 Aug 2018 16:44:28 +0000
Message-ID: <44718.c412286957@nixpkgs.nixlore.dev>
In-Reply-To: <44718@nixpkgs.nixlore.dev>
References: <44718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44718#issuecomment-412286957
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum I've been - unsuccessfully - trying to use the latest cabal-helper as suggested: I tried asking on irc to no avail so trying here.

First I tried in shell.nix override-source and/or overrides
```
let
  pkgs = import <nixpkgs> { };

  drv = pkgs.haskellPackages.developPackage {
      root = ./.;

      # adding the problematic ghc-mod here
      modifier = drv:
      pkgs.haskell.lib.addBuildDepends drv (with pkgs.haskellPackages; [ 
          # hlint 
          ghc-mod
          # cabal-install
      ]);

      source-overrides =
      { # Use a specific hackage version
        # cabal-helper = "0.8.1.0"; # instead of the problematic 0.8.0.2

        # rev for "0.8.1.0";
        cabal-helper = pkgs.fetchFromGitHub  
          { owner = "DanielG";
            repo = "cabal-helper";
          rev    = "e2a41086c2b044f4d9c1276a920bba8e3eeb501c";
          sha256 = "0b3qahifb42vx0s0h43lqznmykmgii268jc2d0rc7l6haiq610kd";

          };
      };

      overrides = self: super:
      { # Don't run a package's test suite


      };

    };
in
  drv

```
then I tried via the overlay
```
self: prev:
{

  haskell = prev.haskell // {
    packageOverrides = hself: hsuper: rec {  

      cabal-helper = hsuper.callCabal2nix "cabal-helper" (prev.fetchFromGitHub {
        owner  = "DanielG";
        repo   = "cabal-helper";
          rev    = "e2a41086c2b044f4d9c1276a920bba8e3eeb501c";
          sha256 = "0b3qahifb42vx0s0h43lqznmykmgii268jc2d0rc7l6haiq610kd";

      }) {};
    };

  };
}

```
yet always "0.8.0.2" gets chosen ?
```
these derivations will be built:
  /nix/store/5fp73128n65fg4zjppl967s51q5zd5p3-cabal-plan-0.4.0.0.drv
  /nix/store/f9f57g6achgkawwlbga644hglmi3anlj-cabal-helper-0.8.0.2.drv
```
