From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Thu, 06 Apr 2017 05:08:22 +0000
Message-ID: <23614.c292070309@nixpkgs.nixlore.dev>
In-Reply-To: <23614@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#issuecomment-292070309
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written initially the goal was to reduce the build dependencies for GHCJS packages from two compilers (GHCJS and GHC) to one (GHCJS). To me it seems odd that we would want to bring in a second independent compiler (weighing in at 1GB) for such a mundane task as compiling the Setup.hs.

Setting `hyperlinkSource = false` for cabal was just to break a bootstrap cycle involving hscolour. We should be able to rebuild it at a later stage with hyperlinked haddock. I will look into it.

Your PR regarding hsc2hs looks good to me. I don't know what exactly the problem is (how to use C bindings with GHCJS isn't obvious to me in the first place), but using hsc2hs from GHCJS sounds like the right default for GHCJS packages.

The overhead of nodejs-run GHCJS-compiled JavaScript vs. GHC-compiled native code is a conceivable argument to bring in GHC as an optimization. I would be surprised if the difference were not dwarfed by the actual compilation done by GHCJS, after all Setup.hs typically does little more than call out to binaries, so I would probably try to benchmark it before opting against the conceptual simpler default. But if you feel strongly about it, by all means revert the change. A clean cross-compiler architecture should be able to support that. We need to distinguish between a compiler A (host -> host) used to compile the Setup.hs and a compiler B (host -> target) which is driven by the A compiled Setup.hs. We already have some logic for that in `haskell-modules/generic-builder.nix`, but e.g. miss a separate package-db for setup dependencies which need to come from the default pkg set for A not from B. That the `setupHaskellDepends` dependencies are resolved with the rest of the actual package dependencies via `callPackage` in the same package set is actually only sound when A = B, so that would have to be changed as well (and actually should be for the benefit of general cross-compilation independent of this issue)
