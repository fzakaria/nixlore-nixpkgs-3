From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.corefreq: install module through modules_install
Date: Sat, 19 Dec 2026 21:05:32 +0000
Message-ID: <604737.c7874696601@nixpkgs.nixlore.dev>
In-Reply-To: <604737@nixpkgs.nixlore.dev>
References: <604737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604737#issuecomment-7874696601
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219210532.HtNEo9FMmso5QZ-jbgPsg6eJ8cgZDoShuvtqfOZfPes@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604737`
Commit: `0956fec2ac096a5545356ff82052d6620d0a54c0`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxKernel.packages.linux_6_6.corefreq

  ✅ 7 packages built:

- linuxKernel.packages.linux_6_1.corefreq
- linuxKernel.packages.linux_6_12.corefreq
- linuxPackages.corefreq (linuxKernel.packages.linux_6_18.corefreq)
- linuxPackages_latest.corefreq (linuxKernel.packages.linux_7_3.corefreq)
- linuxPackages_xanmod.corefreq (linuxKernel.packages.linux_xanmod.corefreq)
- linuxPackages_xanmod_latest.corefreq (linuxKernel.packages.linux_xanmod_latest.corefreq, linuxPackages_xanmod_stable.corefreq)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)

---

linuxKernel.packages.linux_6_6.corefreq
<pre>  MD [build/module]
  LN [build/Makefile]
  LN [build/module/corefreqk.c]
  CC [build/corefreqd.o]
  CC [build/corefreqm.o]
  LD [build/corefreqd]
  CC [build/corefreq-cli.o]
  CC [build/corefreq-ui.o]
  CC [build/corefreq-cli-rsc.o]
  CC [build/corefreq-cli-json.o]
  CC [build/corefreq-cli-extra.o]
  LD [build/corefreq-cli]
  CC [M]  /build/source/build/module/corefreqk.o
/build/source/build/module/corefreqk.c:527:35: error: initialization of &#x27;void (*)(struct cpufreq_policy *)&#x27; from incompatible pointer type &#x27;int (*)(struct cpufreq_policy *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  527 |                         .exit   = CoreFreqK_Policy_Exit,
      |                                   ^~~~~~~~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[2]: *** [/nix/store/bfh8fx1sa4cd7mm7sw6vy6msw0vj80rp-linux-6.6.166-dev/lib/modules/6.6.166/source/scripts/Makefile.build:243: /build/source/build/module/corefreqk.o] Error 1
make[1]: *** [/nix/store/bfh8fx1sa4cd7mm7sw6vy6msw0vj80rp-linux-6.6.166-dev/lib/modules/6.6.166/source/Makefile:1948: /build/source/build] Error 2
make: *** [Makefile:182: build/corefreqk.ko] Error 2</pre>
