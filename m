From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could Hydra build haskell packages for the latest compiler on release branches?
Date: Mon, 04 Feb 2019 17:06:34 +0000
Message-ID: <34666.c460328737@nixpkgs.nixlore.dev>
In-Reply-To: <34666@nixpkgs.nixlore.dev>
References: <34666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34666#issuecomment-460328737
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the starting post was actual a year ago and now it makes more sense to use 18.09.

Still, I don't see why many people would use the latest compiler (ghc-8.6.3) in release-18.09. The package set is not intended to support that compiler. A good chunk of packages will compile, but many other's won't because they lack version updates of appropriate Cabal flags or bath. Personally, I'd rather use `ghc-8.6.3` from `master`. Mixing build environments from different branches of Nixpkgs on the same machine is no big deal, so why bother using the unsupported configuration?

> BTW I encountered a number of packages from haskellPackages in 18.09 which fail to build - could it make sense to report them here?

If you happen to have fixes, then opening a PR is certainly welcome. Reporting a failed build without a fix is still useful, I guess, but I don't know how many people actually spend their spare time fixing those builds. If it's a very important package like `cabal-install` or `pandoc`, then I will typically do it, but beyond that I usually don't have the time and energy to worry about builds that I don't personally use.
