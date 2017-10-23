From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcjsHEAD: bump ghcjs shims
Date: Mon, 23 Oct 2017 17:28:24 +0000
Message-ID: <30726.c338734739@nixpkgs.nixlore.dev>
In-Reply-To: <30726@nixpkgs.nixlore.dev>
References: <30726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30726#issuecomment-338734739
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an additional commit which fixes the build of `haskell.packages.ghcjsHEAD.fail` which failed with:
 
```
haddock: No input file(s).
```

The `fail` package only [exposes](http://hackage.haskell.org/package/fail-4.9.0.0/fail.cabal) the `Control.Monad.Fail` module when build with GHC(JS) older than 8.0. For some reason the haddock phase, when building with ghcjs, fails when there are no modules to document. The strange thing is that the haddock phase does succeed when building with ghc.
