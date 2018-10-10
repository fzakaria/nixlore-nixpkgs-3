From: "franckrasolo" <franckrasolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Wed, 10 Oct 2018 12:56:02 +0000
Message-ID: <47901.c428560468@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-428560468
X-GitHub-Login: franckrasolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: Cachix, I may be interested in that, but I'd prefer to get the official NixOS Hydra building `haskellPackages` for `aarch64` now that this fix is in master.

I'd prefer that too, ideally.

> In fact, as of trunk evaluation 1482713, you can see that the official Hydra is now trying to build Haskell stuff on `aarch64`:
> 
> https://hydra.nixos.org/eval/1482713#tabs-new
> 
> Unfortunately, as you can see from [here](https://hydra.nixos.org/build/82539913/nixlog/1/tail), GHC 8.4.3 didn't finish, because the build ran out of time in stage1. It looks like the Hydra gives up on a job after 10 hours, but maybe we can convince the admins to bump that for `aarch64` builds in the interest of generating a working GHC.

Well, it's somewhat encouraging that `aarch64` builds of `nixpkgs/trunk` are happening again.

Is the error below, taken from the [log](https://hydra.nixos.org/build/82536577) of one of the `ghc822` builds, the cause or the result of the timeout?
```
ghc: failed to create OS thread: Resource temporarily unavailable
make[1]: *** [libraries/ghc-boot/ghc.mk:3: libraries/ghc-boot/dist-boot/build/GHC/PackageDb.o] Error 1
make: *** [Makefile:125: all] Error 2
builder for '/nix/store/8rbmj6xlfndcrma77b6swmyy9hdwiz7p-ghc-8.2.2.drv' failed with exit code 2
```

If the latter, a 10-hour timeout at perhaps at best half-way through stage1 would suggest that it might take over a day or so for any given version of GHC to build successfully from source.

Could the `OfBorg` admins exceptionally allow just one specific build (say `ghc822`) or at least one evaluation of a jobset without timeout? Knowing how long non-binary GHC builds take on the shiny new `aarch64` builder would obviously help tweak the timeout value. Interestingly, build durations for other CPU architectures vary a fair bit, taking anything from 50+ minutes up to a little over 5 hours.

> Anyway, let's circle back on this in a week or so after we've given the Hydra admins time to consider the impact of this commit on the `aarch64` builder workload.

Agreed.
