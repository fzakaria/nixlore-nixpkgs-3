From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 07:06:04 +0000
Message-ID: <45340.c414217637@nixpkgs.nixlore.dev>
In-Reply-To: <45340@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#issuecomment-414217637
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know a previous PR for POWER existed …

ppc64 is just one bit flip in the MSR (machine status register) away from ppc64le (just like 32-bit mode), so every ppc64le computer could (and I have every intention to at least try) run ppc64 code (even in the same OS if the kernel supports it, which Linux doesn't AFAIK). The author of the previous PR was right in that the firmware of older ppc64 hardware and pretty much all ppc32 hardware could only boot big-endian OSs. In fact OpenPower systems which are generally marketed as ppc64le hardware actually boot in big-endian mode AFAIK, and then switch to whatever the OS is compiled for. That's why I introduced a more general isPower inspection predicate (and endian-specific options can then check isBigEndian or isLittleEndian) for platforms.

I did see a GCC config option (--with-long-double-128) in that PR which could have saved me about 50h of my life had I known about it earlier. Using that allowed me to remove some hackery in glibc. (I can squash before merging, if that's desired)

You may note that this PR also allows you to build a musl stdenv, which the earlier one didn't, AFAICS.
