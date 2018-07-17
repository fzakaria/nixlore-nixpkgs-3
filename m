From: "sol" <sol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Tue, 17 Jul 2018 08:32:15 +0000
Message-ID: <43498.c405503599@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405503599
X-GitHub-Login: sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bugs in upstream's Cabal files should be fixed upstream. 

This is a `cabal-install` bug, not a bug in any package specifications.

Executables of dependencies are on the `PATH` by design.  This was implemented by @23Skidoo for the specific purpose of bringing build tools into scope.

Here is the corresponding [code](https://github.com/haskell/cabal/blob/master/cabal-install/Distribution/Client/Sandbox.hs#L254), git commit https://github.com/haskell/cabal/commit/7dc0a100dde7b013dd740366d831e3416f27b6e4 and issue https://github.com/haskell/cabal/issues/1120.

That it doesn't work with `cabal new-build` anymore is a breaking change to how `cabal-install` interprets the `.cabal` spec;  and that people like @hvr try to [disguise it as a "bug fix"](https://github.com/haskell/cabal/issues/5105#issuecomment-363054734) does not change the picture.

Don't get me wrong, I'm not saying that breaking changes to the `.cabal` spec itself are a absolute no-go, but they should be done with caution and a deprecation cycle.  This did not happen here.

`stack` chose not to follow `cabal-installs`'s way of re-interpreting the `.cabal` spec.  Would that also be an option for Nix?

**As a side note:** Specifying `hspec-discover` in `build-tool-depends` does not guarantee that you get a version of `hspec-discover` that matches `hspec` unless you specify exact versions for both `hspec` and `hspec-discover`.  On the other hand, pulling in `hspec-discover` as a dependency guarantees that the two versions match.
