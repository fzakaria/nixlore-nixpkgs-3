From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tsme-test: install module through modules_install
Date: Mon, 21 Dec 2026 06:43:50 +0000
Message-ID: <605360.c7904048975@nixpkgs.nixlore.dev>
In-Reply-To: <605360@nixpkgs.nixlore.dev>
References: <605360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605360#issuecomment-7904048975
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605360`
Commit: `5070989df65f911d2d50ba24b354dfb2d5453ebc`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- linuxPackages_latest.tsme-test (linuxKernel.packages.linux_7_3.tsme-test)
- linuxPackages_xanmod_latest.tsme-test (linuxKernel.packages.linux_xanmod_latest.tsme-test, linuxPackages_xanmod_stable.tsme-test)
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)

  ✅ 5 packages built:

- linuxKernel.packages.linux_6_1.tsme-test
- linuxKernel.packages.linux_6_12.tsme-test
- linuxPackages.tsme-test (linuxKernel.packages.linux_6_18.tsme-test)
- linuxKernel.packages.linux_6_6.tsme-test
- linuxPackages_xanmod.tsme-test (linuxKernel.packages.linux_xanmod.tsme-test)

---

Error logs: `x86_64-linux`

linuxPackages_latest.tsme-test
<pre>/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/include/linux/printk.h:483:33: note: in definition of macro &#x27;printk_index_wrap&#x27;
  483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
      |                                 ^~~~~~~~~~~
/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/include/linux/printk.h:574:9: note: in expansion of macro &#x27;printk&#x27;
  574 |         printk(KERN_NOTICE pr_fmt(fmt), ##__VA_ARGS__)
      |         ^~~~~~
tsme-test.c:103:17: note: in expansion of macro &#x27;pr_notice&#x27;
  103 |                 pr_notice(&quot;SME status: cpuid_ebx(0x8000001f)=%#010x\n&quot;, cpuid_ebx(0x8000001f));
      |                 ^~~~~~~~~
tsme-test.c:119:9: error: implicit declaration of function &#x27;rdmsrl&#x27;; did you mean &#x27;rdmsr&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  119 |         rdmsrl(0xc0010010, msr);
      |         ^~~~~~
      |         rdmsr
make[4]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/scripts/Makefile.build:290: tsme-test.o] Error 1
make[3]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_xanmod_latest.tsme-test
<pre>/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/include/linux/printk.h:483:33: note: in definition of macro &#x27;printk_index_wrap&#x27;
  483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
      |                                 ^~~~~~~~~~~
/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/include/linux/printk.h:574:9: note: in expansion of macro &#x27;printk&#x27;
  574 |         printk(KERN_NOTICE pr_fmt(fmt), ##__VA_ARGS__)
      |         ^~~~~~
tsme-test.c:103:17: note: in expansion of macro &#x27;pr_notice&#x27;
  103 |                 pr_notice(&quot;SME status: cpuid_ebx(0x8000001f)=%#010x\n&quot;, cpuid_ebx(0x8000001f));
      |                 ^~~~~~~~~
tsme-test.c:119:9: error: implicit declaration of function &#x27;rdmsrl&#x27;; did you mean &#x27;rdmsr&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  119 |         rdmsrl(0xc0010010, msr);
      |         ^~~~~~
      |         rdmsr
make[4]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/scripts/Makefile.build:290: tsme-test.o] Error 1
make[3]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:2243: .] Error 2
make[2]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_zen.tsme-test
<pre>/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/include/linux/printk.h:483:33: note: in definition of macro &#x27;printk_index_wrap&#x27;
  483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
      |                                 ^~~~~~~~~~~
/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/include/linux/printk.h:574:9: note: in expansion of macro &#x27;printk&#x27;
  574 |         printk(KERN_NOTICE pr_fmt(fmt), ##__VA_ARGS__)
      |         ^~~~~~
tsme-test.c:103:17: note: in expansion of macro &#x27;pr_notice&#x27;
  103 |                 pr_notice(&quot;SME status: cpuid_ebx(0x8000001f)=%#010x\n&quot;, cpuid_ebx(0x8000001f));
      |                 ^~~~~~~~~
tsme-test.c:119:9: error: implicit declaration of function &#x27;rdmsrl&#x27;; did you mean &#x27;rdmsr&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  119 |         rdmsrl(0xc0010010, msr);
      |         ^~~~~~
      |         rdmsr
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: tsme-test.o] Error 1
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>
