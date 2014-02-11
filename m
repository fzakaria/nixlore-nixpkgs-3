From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed HTTP < 2.5 as they do not build with the current haskell-platform
Date: Tue, 11 Feb 2014 12:42:32 +0000
Message-ID: <1666.c34750511@nixpkgs.nixlore.dev>
In-Reply-To: <1666@nixpkgs.nixlore.dev>
References: <1666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1666#issuecomment-34750511
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the right way to handle this situation is to generate different versions of `haskell-packages.nix` automatically. (I've experimented with this in https://github.com/NixOS/cabal2nix/tree/pkglist-experiment.) The idea is that you have a list of packages that you want to provide. Now, the closure of that package list (i.e. the complete set with all dependencies) depends on the environment in which you compile. If you use ghc 6.x, then you need quite different package versions than you do if you compile with ghc 7.x. Similarly, the dependencies (and flags) are going to vary if you compile with llvm instead of gcc, etc. I don't believe it's possible to manage all those variations manually. The package set that we have today is already too complicated to do that.
