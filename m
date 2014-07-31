From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc704.haddock doesn't compile
Date: Thu, 31 Jul 2014 17:50:24 +0000
Message-ID: <2815.c50793937@nixpkgs.nixlore.dev>
In-Reply-To: <2815@nixpkgs.nixlore.dev>
References: <2815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2815#issuecomment-50793937
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti OK, the problem was trivial.  Two of the old `haddock` expressions were setting `extraBuildInputs` rather than `buildTools`.  This has the effect of wiping out the calculations done in the `cabal` builder for adding secondary dependencies, which ultimately dropped `hscolour` as a dependency.

My apologies for taking so long, it was not my intention to ignore this.
