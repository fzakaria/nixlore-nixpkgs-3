From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Mon, 05 Oct 2015 15:45:58 +0000
Message-ID: <10215.c145576139@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145576139
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti the package set in `haskell.packages.ghcjs` is intended to be compiled with GHCJS. What we need is a package set that contains the same versions of the packages as `haskell.packages.ghcjs` but is intended to be compiled with whatever GHC compiler GHCJS expects (as of today, ghc7102). In another words, what I propose as `haskell.packages.ghc7102_for_ghcjsHEAD` is `ghc7102` but with some packages restricted to exactly the same versions that GHCJS uses, which means that `ghc7102_for_ghcjsHEAD` and `ghc7102` will share most package definitions, so there won't be a need to recompile every derivation in this package set if we already have compiled it for `ghcj7102`.

Remember: the goal here is to be able to ensure that, for projects that need to be compiled with both GHC and GHCJS we can pick two package sets that provide the same versions of Haskell libraries. In this way we can be certain in cases such as the HTTP client/server example I gave before that we are using the same version of libraries both in the server and the client, which leads to a predictable interaction between the client and the server. 

_Minor note about the nomenclature I am using: What is now called `haskell.packages.ghcjs` should probably have been called `haskell.packages.ghcjsHEAD`, but it is not worth changing it now. I am using the name `ghcjsHEAD` here to make explicit the fact that we are talking about an unreleased version of GHCJS. Eventually, when official releases are available, we will have `haskell.packages.ghcjs020`, `haskell.packages.ghc7102_for_ghc020` and the like._

@peti does this make sense to you?
