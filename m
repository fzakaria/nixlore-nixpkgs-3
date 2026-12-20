From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76-acpi: install module through modules_install
Date: Sun, 20 Dec 2026 05:14:19 +0000
Message-ID: <604942.c7881015110@nixpkgs.nixlore.dev>
In-Reply-To: <604942@nixpkgs.nixlore.dev>
References: <604942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604942#issuecomment-7881015110
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604942`
Commit: `e10218babc6e7ecc1492295a206dc1f018d5eefe`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- linuxPackages_latest.system76-acpi (linuxKernel.packages.linux_7_3.system76-acpi)
- linuxPackages_xanmod_latest.system76-acpi (linuxKernel.packages.linux_xanmod_latest.system76-acpi, linuxPackages_xanmod_stable.system76-acpi)
- linuxPackages_zen.system76-acpi (linuxKernel.packages.linux_zen.system76-acpi)

  ✅ 5 packages built:

- linuxKernel.packages.linux_6_1.system76-acpi
- linuxKernel.packages.linux_6_12.system76-acpi
- linuxPackages.system76-acpi (linuxKernel.packages.linux_6_18.system76-acpi)
- linuxKernel.packages.linux_6_6.system76-acpi
- linuxPackages_xanmod.system76-acpi (linuxKernel.packages.linux_xanmod.system76-acpi)

---

Error logs: `x86_64-linux`

linuxPackages_latest.system76-acpi
<pre>      |                ^
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:564:16: warning: excess elements in struct initializer
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:570:1: warning: data definition has no type or storage class
  570 | module_acpi_driver(system76_driver);
      | ^~~~~~~~~~~~~~~~~~
system76_acpi.c:570:1: error: type defaults to &#x27;int&#x27; in declaration of &#x27;module_acpi_driver&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
system76_acpi.c:570:1: error: parameter names (without types) in function declaration [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeclaration-missing-parameter-type-Wdeclaration-missing-parameter-type8;;]
system76_acpi.c:560:27: error: storage size of &#x27;system76_driver&#x27; isn&#x27;t known
  560 | static struct acpi_driver system76_driver = {
      |                           ^~~~~~~~~~~~~~~
system76_acpi.c:560:27: warning: &#x27;system76_driver&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
make[4]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/scripts/Makefile.build:290: system76_acpi.o] Error 1
make[3]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/pss7ygjgmg2c51cvx583bzpiijdkbicw-linux-7.3.10-dev/lib/modules/7.3.10/build&#x27;
make: *** [Makefile:5: all] Error 2</pre>

linuxPackages_xanmod_latest.system76-acpi
<pre>      |                ^
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:564:16: warning: excess elements in struct initializer
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:570:1: warning: data definition has no type or storage class
  570 | module_acpi_driver(system76_driver);
      | ^~~~~~~~~~~~~~~~~~
system76_acpi.c:570:1: error: type defaults to &#x27;int&#x27; in declaration of &#x27;module_acpi_driver&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
system76_acpi.c:570:1: error: parameter names (without types) in function declaration [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeclaration-missing-parameter-type-Wdeclaration-missing-parameter-type8;;]
system76_acpi.c:560:27: error: storage size of &#x27;system76_driver&#x27; isn&#x27;t known
  560 | static struct acpi_driver system76_driver = {
      |                           ^~~~~~~~~~~~~~~
system76_acpi.c:560:27: warning: &#x27;system76_driver&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
make[4]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/scripts/Makefile.build:290: system76_acpi.o] Error 1
make[3]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:2243: .] Error 2
make[2]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7gmpcgijzf37z7ls3ijbh8k11s7pwh0q-linux-xanmod-7.3.10-dev/lib/modules/7.3.10-xanmod2/build&#x27;
make: *** [Makefile:5: all] Error 2</pre>

linuxPackages_zen.system76-acpi
<pre>      |                ^
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:564:16: warning: excess elements in struct initializer
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:570:1: warning: data definition has no type or storage class
  570 | module_acpi_driver(system76_driver);
      | ^~~~~~~~~~~~~~~~~~
system76_acpi.c:570:1: error: type defaults to &#x27;int&#x27; in declaration of &#x27;module_acpi_driver&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
system76_acpi.c:570:1: error: parameter names (without types) in function declaration [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeclaration-missing-parameter-type-Wdeclaration-missing-parameter-type8;;]
system76_acpi.c:560:27: error: storage size of &#x27;system76_driver&#x27; isn&#x27;t known
  560 | static struct acpi_driver system76_driver = {
      |                           ^~~~~~~~~~~~~~~
system76_acpi.c:560:27: warning: &#x27;system76_driver&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: system76_acpi.o] Error 1
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:5: all] Error 2</pre>
