From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.corefreq: install module through modules_install
Date: Mon, 21 Dec 2026 03:49:41 +0000
Message-ID: <604737.c7900941390@nixpkgs.nixlore.dev>
In-Reply-To: <604737@nixpkgs.nixlore.dev>
References: <604737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604737#issuecomment-7900941390
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221034941.AzaXIKnbd6ReYA-ekteGr155AmKeAxaD3YgvkkFvb5c@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604737`
Commit: `244f5c02a3780327fbb55c31f6eda0d58d1d61bc`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- linuxKernel.packages.linux_6_6.corefreq
- linuxPackages_latest.corefreq (linuxKernel.packages.linux_7_3.corefreq)

  ✅ 3 packages built:

- linuxKernel.packages.linux_6_12.corefreq
- linuxPackages.corefreq (linuxKernel.packages.linux_6_18.corefreq)
- linuxKernel.packages.linux_6_1.corefreq

---

linuxKernel.packages.linux_6_6.corefreq
<pre>      |         ^~~~~~~
aarch64/coretypes.h:917:33: note: source object allocated here
  917 |                 char            ID[12 + 4];
      |                                 ^~
  CC [build/corefreqm.o]
  LD [build/corefreqd]
  CC [build/corefreq-cli.o]
  CC [build/corefreq-ui.o]
  CC [build/corefreq-cli-rsc.o]
  CC [build/corefreq-cli-json.o]
  CC [build/corefreq-cli-extra.o]
  LD [build/corefreq-cli]
  CC [M]  /build/source/build/module/corefreqk.o
/build/source/build/module/corefreqk.c:258:35: error: initialization of &#x27;void (*)(struct cpufreq_policy *)&#x27; from incompatible pointer type &#x27;int (*)(struct cpufreq_policy *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  258 |                         .exit   = CoreFreqK_Policy_Exit,
      |                                   ^~~~~~~~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[2]: *** [/nix/store/1pk0fcxrwc2qzq6h94lh3ys66anpjsda-linux-6.6.166-dev/lib/modules/6.6.166/source/scripts/Makefile.build:243: /build/source/build/module/corefreqk.o] Error 1
make[1]: *** [/nix/store/1pk0fcxrwc2qzq6h94lh3ys66anpjsda-linux-6.6.166-dev/lib/modules/6.6.166/source/Makefile:1948: /build/source/build] Error 2
make: *** [Makefile:182: build/corefreqk.ko] Error 2</pre>

linuxPackages_latest.corefreq
<pre>                 from /nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/include/linux/stat.h:6,
                 from /nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/include/linux/module.h:13,
                 from module/corefreqk.c:8:
/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/include/linux/bits.h:47:9: error: expected identifier before &#x27;(&#x27; token
   47 |         ((t)(GENMASK_INPUT_CHECK(h, l) +                        \
      |         ^
/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/include/linux/bits.h:51:33: note: in expansion of macro &#x27;GENMASK_TYPE&#x27;
   51 | #define GENMASK(h, l)           GENMASK_TYPE(unsigned long, h, l)
      |                                 ^~~~~~~~~~~~
/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/build/arch/arm64/include/generated/asm/sysreg-defs.h:10490:57: note: in expansion of macro &#x27;GENMASK&#x27;
10490 | #define FPSR_N                                          GENMASK(31, 31)
      |                                                         ^~~~~~~
/nix/store/hixdg5d0k2mml7blm5p7svzdknc7ckky-source/aarch64/coretypes.h:336:9: note: in expansion of macro &#x27;FPSR_N&#x27;
  336 |         FPSR_N          = 31,
      |         ^~~~~~
compilation terminated due to -Wfatal-errors.
make[3]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/scripts/Makefile.build:290: module/corefreqk.o] Error 1
make[2]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:2230: .] Error 2
make[1]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make: *** [Makefile:182: build/corefreqk.ko] Error 2</pre>
