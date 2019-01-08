From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [linux-hardened] RANDSTRUCT can't be enabled, issues with out of tree modules
Date: Tue, 08 Jan 2019 12:29:54 +0000
Message-ID: <53592.c452281626@nixpkgs.nixlore.dev>
In-Reply-To: <53592@nixpkgs.nixlore.dev>
References: <53592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53592#issuecomment-452281626
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to take anything that allows us to enable the feature and have out-of-tree modules work. That said, some half-baked ideas below.

>  use something like SHA256(kernel version || "user configured seed (with nixpkgs default)")

I take it that the reason to index on the kernel version is to ensure that the value changes intermittently even with a fixed input seed? If so it seems like kernel version strings are too predictable to offer much improvement.  Maybe the nixpkgs default could be derived from the nixpkgs revision (or maybe use that as the index).  Hashing the input to get a predictably sized value seems like a good idea in any case.  I suspect that for distro kernels it won't matter too much what we do for the seed.

My inclination was to try to carry over the build-time random seed to the out-of-tree module build somehow.  If carrying the seed forward works, then there'd be no reason to let the user override the seed as such because it'll be different every time a build runs (and would be shared by all the packages built as part of the `linuxPackages` set).  I think we could simply embed a string like "local" in the drv name to ensure local builds.

Given that kernel packages are rebuilt more often than new kernel versions are released, the range should be a fair bit greater with build-time random values (assuming they don't know exactly which channel/rev you're running on), but I've no idea whether that translates to significant increase in dollar cost to carry out an exploit.   It seems most prudent to  just assume that compile-time randomization in distro kernels is trivially defeatible & focus on making the local build scenario as good as possible.

For reproducibility, making the seed explicit/exogenous would be good, so that's something to consider & favours your approach over build-time randomization.

EDIT: I should note that I have no particular expertise in crypto, so take all of the above with your preferred condiments, or disregard entirely.
