From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell: get cabal-install 3.0.0.0 building on ghc-8.6.5 and ghc-8.8.1
Date: Wed, 28 Aug 2019 13:21:13 +0000
Message-ID: <67624.c525742374@nixpkgs.nixlore.dev>
In-Reply-To: <67624@nixpkgs.nixlore.dev>
References: <67624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67624#issuecomment-525742374
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskell.packages.ghc865.cabal-install

@GrahamcOfBorg build haskell.packages.ghc881.cabal-install

@GrahamcOfBorg build cabal-install

---------------------------------------------------------------------------------------------

*edit*: This was dumb.  `haskell.packages.ghc865.cabal-install` won't be able to be built until `hackage2nix` is run again and the `resolv_0_1_1_2` package is generated for us.  When that happens, `cabal-install` should start building again.

You can see that building `haskell.packages.ghc881.cabal-install` *does* currently succeed with this PR though, since it uses the latest version of `resolv` (0.1.1.3).
