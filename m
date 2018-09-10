From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Mon, 10 Sep 2018 02:25:17 +0000
Message-ID: <45717.c419769294@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-419769294
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But you do need to check for the specific architecture from time to time.

> That is not OS-specific, so it should be done not with system but with:
> `stdenv.hostPlatform.isArm && stdenv.hostPlatform.parsed.cpu.version <= 6`
> That's a totally legit use-case, but not one which I think is common enough to deserve a shorthand.

These system strings are what I and other people know, this other stuff I have no idea even existed. (And given these sort of checks are needed only in ultra rare situations, probably shouldn't since to me they seem to raise more questions than they answer, e.g what's this `stdenv.hostPlatform.parsed.cpu.version` even gonna return on an `x86_64`? Will it return `"5tel"` or `5` on `armv5tel-linux`?). Now yes that will assume Linux, but that's the only OS supported on ARMv6 anyway and the chances of that changing are literally so low I won't be thinking about that. In fact I don't even know if `-latomic` is needed on non-GCC-using platforms or is it actually going to break things there.

>  (Even then, it is bad for platforms with more than one ABI and hostPlatform.config is a better choice).

Same thing, if there is no real practical difference, the interface that people know is better.

> I think the main reason to deprecate stdenv.system is the confusion as to what system it is applying to. Is it the system building the software or the system that will run the software. This applies to `stdenv.is*` as well, though.

Both Buildroot and OpenWRT seem to have e.g. `BR2_x86_64` and `CONFIG_x86_64` which are exactly equivalent to our `stdenv.isx86_64` and there seems to be no confusion.
