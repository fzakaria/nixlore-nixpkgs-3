From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Tue, 06 Mar 2018 19:05:18 +0000
Message-ID: <17988.c370891705@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-370891705
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this was built using musl 1.1.11, and bouncing through commit logs shortly thereafter indeed an armv5 atomics/TLS issue was fixed:
>
> https://git.musl-libc.org/cgit/musl/commit/?id=9ee57db8834ee0d9adb1e6a84a75b0818dbfca69

Ah, thanks! That does sound plausible.

> Alignment issue also explains why it seems to work on qemu, which probably (?) doesn't die as badly with unaligned things. Or maybe it does and that's unrelated :). Anyway it seems likely you either already saw that commit and that's partly what informed your conclusion above, or that that commit sure seems to address the problem you describe (and has long been included in the musl used by nixpkgs).

I don't have either ARMv5 hardware or QEMU set up for ARMv5, it's just that the instruction set versions are (mostly) backwards-compatible and in practice the binaries for older ARMs run fine on newer ARMs (possibly with some obsolete instructions trapped and emulated in the kernel). And to clarify the same broken v5 binary runs fine on v6/v7 so I couldn't debug it on my actual HW.  I did look in musl sources once and saw it use different mechanism for various things (including fetching the TLS pointer like in the commit above) depending on the ARM ISA version, it was mostly a guess though.
