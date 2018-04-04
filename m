From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Wed, 04 Apr 2018 21:05:50 +0000
Message-ID: <37401.c378745053@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-378745053
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AArch64 is definitely not ARM and should not match `isArm`. It might be tempting to think it is, but lots of things will simply break down if one does. 

For one, ARM code is 99% backward compatible between architecture revisions (modulo some deprecated instructions which will trap on new chips and can typically be emulated in kernel with just a loss of performance) as in ARMv5 binaries still run fine on ARMv7 chips. While most chips that run AArch64 can also run ARM code, some chips like the Cavium ThunderX on our Hydra support only AArch64 mode. Also to bring more confusion to the mix, there are also some CPU cores labeled "ARMv8-A" that only do 32-bit mode.

Second, an ARM GCC can compile code for all ARM architecture revisions just by passing and `-march=armvX`. (This is required by for example when compiling U-Boot for my board where the first-stage bootloader runs on a tiny auxilary ARMv4 core which then boots the proper bootloader on the big ARMv7 CPU.). In contrast, an AArch64 GCC can't build 32-bit code at all (and neither can an AArch64 binutils assemble it).

ARM and AArch64 assembly language are not at all compatible. They even the changed the comment character in the AArch64 assembler syntax. (In contrast, some x86 assembler code in the kernel works for both the i686 and x86_64, with an admittedly obnoxious amount of macros).

As far as I can tell, other distros don't treat AArch64 as ARM either. In Fedora's RPM spec files, `%ifarch %{arm}` does not match AArch64. In Buildroot, having `BR2_aarch64` set does not imply `BR2_arm` being set, they are mutually exclusive. In Gentoo, `KEYWORDS=arm` does not imply anything about AArch64 support.

So in short, the current names+behaviour match what other distros are using. I see no reason to be diverging from them.
