From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Fri, 09 Oct 2015 02:16:40 +0000
Message-ID: <10215.c146737862@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146737862
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'm not convinced this problem can be solved with the way things currently work unless we want to create another package set.

Ultimately what we're looking for is a way to compile the same package with two (or more) different compilers. This way we can be sure we're using the same package version with both compilers. However, a Haskell derivation can only contain one set of build information (`buildDepends`, `libraryHaskellDepends`, etc.). This becomes a problem when different compilers require different build information - in this case the derivation will only work with one of them. The only way around that is to create a second derivation with the build information overridden. But then in order to use the same package versions across two different compilers we'd need to have two different package sets. In the case of GHCJS + GHC, this would be along the lines of @k0001's `ghc7102_for_ghcjsHEAD` suggestion.

While I think that seems like the best bet in the short term, it would definitely add extra maintenance overhead in the long term, and I think that it covers up an issue with the current infrastructure - the current Haskell derivation format can't support the growing complexity of the Haskell world.

A Haskell package at a single version point may be capable of being compiled by multiple different compilers - either through inherent compatibility or through having specific instructions for each compiler (eg. `if impl(ghc < 7.8.4) ...`). Nix's Haskell derivations, on the other hand, tightly couple the derivation and version to the build implementation (and compiler). That is, if you need different build information for different compilers then you need different derivations. In fact, if you want to use different compilers at all (even with the exact same derivations) you'll need different package sets, since the compiler is [hardcoded into the package set itself](https://github.com/NixOS/nixpkgs/blob/7d3ffc5bf857b8db0af3c5b8f54216c6993b2ce5/pkgs/top-level/haskell-packages.nix#L107).

An alternative would be if each derivation could contain build information for different compilers, just as the `.cabal` file can. The derivation would then be evaluated against the compiler at the point it is instantiated, rather than having that hardcoded into the package set. We'd then be able to do something like the following:
``` nix
let
  hPkgs = pkgs.haskellPackages;
  ghcPkgs = hPkgs.lts-3_8 // hPkgs.ghc;
  ghcDrv = ghcPkgs.mkDerivation {
    # ...
    buildDepends = with ghcPkgs; [
      # ...
    ];
  };
  ghcjsPkgs = hPkgs.lts-3_8 // hPkgs.ghcjs;
  ghcjsDrv = ghcjsPkgs.mkDerivation {
    # ...
    buildDepends = with ghcjsPkgs; [
      # ...
    ];
  };
```
Basically, GHC and GHCJS are using the same package set, since any special build information needed to build a package with either compiler would already be contained within the packages in the set. They'd also be able to include the packages that are built-in to either compiler, since those packages could just return `null` for that compiler. `haskellPackages.ghc` and `haskellPackages.ghcjs` would presumably contain any overrides for package versions (the overrides for build information would be part of the packages themselves). Admittedly I haven't had the time to really think this through too hard yet so it may have some flaws, but I think that it works to address the direction Haskell is heading, with more and more use of alternate compilers (and it also introduces some nice separation of concerns, hopefully).
