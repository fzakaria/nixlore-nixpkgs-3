From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable parallel building of GHC on aarch64.
Date: Mon, 29 Oct 2018 23:53:10 +0000
Message-ID: <48446.c434122668@nixpkgs.nixlore.dev>
In-Reply-To: <48446@nixpkgs.nixlore.dev>
References: <48446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48446#issuecomment-434122668
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The entire community benefits from having successful Hydra builds of GHC on aarch64, so I think that's the right tradeoff, even if it causes an inconvenience for you, personally.

With `enableParallelBuilding = true`, this derivation is nondeterministic in a critically bad way. If a derivation needed to be made nondeterministic to enable Hydra builds in a more benign way (i.e. something less than memory corruption), I'd certainly agree. However, unless these GHC binaries are passing validation (IIRC full validation isn't run, but perhaps it is) or we know for sure that the microarchitecture Hydra is using to build these is unaffected, I wouldn't trust the binaries in these packages.

I should've qualified "my" more carefully; my organization has its own Nix infrastructure and GHC tweaks, so we aren't using these binaries anyway. In general, I think a person with afflicted hardware would rather wait for a working binary to build, rather than download one from Hydra that might be arbitrarily broken due to this GHC bug.

> It's timing out after 10 hours, which is interesting, because before this change, when ghc843 was being built with enableParallelBuilding disabled, it always took > 10 hours and therefore Hydra killed it mid-build. 

As I wrote in the GHC bug report, a common failure mode is a threaded Haskell program hanging forever, waiting on a futex. Perhaps this is the culprit?

> I will say, though, that on my own personal Hydra, I'm doing a daily build of 3 of my own Haskell packages using ghc843 from a daily Nixpkgs master snapshot, using the NixOS community aarch64 builder.

You might be running on unafflicted hardware (which seems to be any microarch without dynamic execution) or you've flipped three heads in a row.

> I thought -j and --make are only used in building ghc-cabal and running the test suite. Where else is it used? We should probably disable the test quite though, unless we can figure out how to limit the -j for just that.

IIRC it's also used when building the boot packages, but I could be wrong.
