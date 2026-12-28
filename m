From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xone: 0.5.8 -> 0.6.0
Date: Mon, 28 Dec 2026 21:40:03 +0000
Message-ID: <606604.c8165157466@nixpkgs.nixlore.dev>
In-Reply-To: <606604@nixpkgs.nixlore.dev>
References: <606604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606604#issuecomment-8165157466
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606604`
Commit: `c969276dcfe7f27e27e68d7730f9324170e6fc66`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxKernel.packages.linux_6_6.xone

  ✅ 7 packages built:

- linuxKernel.packages.linux_6_12.xone
- linuxPackages_latest.xone (linuxKernel.packages.linux_7_4.xone)
- linuxPackages.xone (linuxKernel.packages.linux_6_18.xone)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone, linuxPackages_xanmod_stable.xone)
- linuxKernel.packages.linux_7_3.xone
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)

---

linuxKernel.packages.linux_6_6.xone
<pre>  CC [M]  /build/source/transport/wired.o
  LD [M]  /build/source/xone_gip_madcatz_strat.o
  LD [M]  /build/source/xone_gip_madcatz_glam.o
  LD [M]  /build/source/xone_gip_pdp_jaguar.o
  LD [M]  /build/source/xone_gip_chatpad.o
/build/source/transport/dongle.c:2288:10: error: &#x27;struct usb_driver&#x27; has no member named &#x27;drvwrap&#x27;
 2288 |         .drvwrap.driver.shutdown = xone_dongle_shutdown,
      |          ^~~~~~~
/build/source/transport/dongle.c:2288:36: error: initialization of &#x27;int (*)(struct usb_interface *)&#x27; from incompatible pointer type &#x27;void (*)(struct device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 2288 |         .drvwrap.driver.shutdown = xone_dongle_shutdown,
      |                                    ^~~~~~~~~~~~~~~~~~~~
/build/source/transport/dongle.c:2288:36: note: (near initialization for &#x27;xone_dongle_driver.pre_reset&#x27;)
/build/source/transport/dongle.c:2150:13: note: &#x27;xone_dongle_shutdown&#x27; declared here
 2150 | static void xone_dongle_shutdown(struct device *dev)
      |             ^~~~~~~~~~~~~~~~~~~~
make[2]: *** [/nix/store/k3x0vz965w5z4cnxjh37pc2v75i4rysh-linux-6.6.166-dev/lib/modules/6.6.166/source/scripts/Makefile.build:243: /build/source/transport/dongle.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/k3x0vz965w5z4cnxjh37pc2v75i4rysh-linux-6.6.166-dev/lib/modules/6.6.166/source/Makefile:1948: /build/source] Error 2
make: *** [/nix/store/k3x0vz965w5z4cnxjh37pc2v75i4rysh-linux-6.6.166-dev/lib/modules/6.6.166/source/Makefile:234: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/k3x0vz965w5z4cnxjh37pc2v75i4rysh-linux-6.6.166-dev/lib/modules/6.6.166/build&#x27;</pre>
