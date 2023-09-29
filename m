From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm-embedded GCC breaks Zephyr RTOS on nRF51 (Cortex-M0)
Date: Fri, 29 Sep 2023 01:26:50 +0000
Message-ID: <63143.c1740188422@nixpkgs.nixlore.dev>
In-Reply-To: <63143@nixpkgs.nixlore.dev>
References: <63143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63143#issuecomment-1740188422
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure I've discovered the cause of this problem, although now I'm working on building [ArduPilot](https://ardupilot.org/) with a fully Nix built toolchain, and I haven't gone back and tested my Zephyr project.

The key difference between `pkgsCross.arm-embedded` and `gcc-arm-embedded` (and Arch's [`arm-none-eabi-gcc`](https://archlinux.org/packages/extra/x86_64/arm-none-eabi-gcc/) package, which is basically equivalent) is that the latter includes multilib versions of all the target libraries (e.g. `newlib`, `libgcc`, `libstdc++`). These libraries are built for a variety of `-march` targets, and the compiler links against the appropriate version. The full list of variants and corresponding `-march` flags can be found here: https://github.com/gcc-mirror/gcc/blob/1fab05a885a308c19cf42b72fd36805ddf27fdc8/gcc/config/arm/t-rmprofile#L30-L31

With `pkgsCross.arm-embedded`, no `-march` flag is passed, so you get target libraries for whatever the default gcc architecture is. In this case the default appears to be `-march=armv4t`, which is not going to work on your standard Cortex-M based microcontroller.

The fix is to manually specify the proper `-march` and other flags in the Nix platform config. Unfortunately, this currently results in rebuilding two copies of gcc (`stage-static` and `stage-final`) and also means that `pkgsCross.arm-embedded` is basically useless. https://github.com/NixOS/nixpkgs/issues/132340 is fixed, this solution should no longer involve rebuilding gcc.

For example, to build ArduPilot for Cortex-M4 and M7 processors, I use the following platform, which is equivalent to the `thumb/v7e-m+fp/hard` multilib variant:
```nix
{
  config = "arm-none-eabi";
  libc = "newlib-nano";
  gcc = {
    arch = "armv7e-m+fp";
    float-abi = "hard";
  };
}
```

Additionally, `newlib-nano` is built with `-O2` instead of `-Os` as in `gcc-arm-embedded`. I've worked around this using `withCFlags [ "-Os" ]`, but this should probably be fixed in the package to match other distributions.

These limitations are the reason there are currently only two usages of `pkgsCross.arm-embedded` in nixpkgs:
- `fusee-launcher`: works because it targets a Cortex-A processor compatible with `-march=armv4t` and also doesn't use any of the standard libraries.
- `arm-trusted-firmware`: built with `-nostdlib`
