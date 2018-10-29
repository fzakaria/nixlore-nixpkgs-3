From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable parallel building of GHC on aarch64.
Date: Mon, 29 Oct 2018 23:22:35 +0000
Message-ID: <48446.c434116805@nixpkgs.nixlore.dev>
In-Reply-To: <48446@nixpkgs.nixlore.dev>
References: <48446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48446#issuecomment-434116805
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TravisWhitaker The entire community benefits from having successful Hydra builds of GHC on `aarch64`, so I think that's the right tradeoff, even if it causes an inconvenience for you, personally. Though it's a pain, you can override `ghc843` for your own builds with an overlay.

However, the point is moot (for now) as it appears that even Hydra is unable to build `ghc843` reliably on `aarch64` since the initial successful build:

https://hydra.nixos.org/build/83144215

It's timing out after 10 hours, which is interesting, because before this change, when `ghc843` was being built with `enableParallelBuilding` disabled, it always took > 10 hours and therefore Hydra killed it mid-build. (Last I checked, the NixOS Hydra is configured to kill builds after 10 hours.)

The first successful build (https://hydra.nixos.org/build/82810083), just after this commit was made, took 8h23m, so it made the cut. But it might be the case that we just got lucky with that build, and that subsequent builds with `enableParallelBuilding` enabled have triggered the bug, causing the build to hang and Hydra to terminate it after 10 hours.

It's also possible that the builds were going fine but just took longer than the first successful build and didn't make the 10 hour cutoff.

So, either way, it appears that this change was not successful in its goal of producing consistent GHC Hydra builds on `aarch64`.

I will say, though, that on my own personal Hydra, I'm doing a daily build of 3 of my own Haskell packages using `ghc843` from a daily Nixpkgs master snapshot, using the NixOS community `aarch64` builder. These daily builds are working fine, so I'm not sure why they're succeeding when the official NixOS ones are not. I'll look into it.
