From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.qc71_laptop: install module through modules_install
Date: Fri, 27 Nov 2026 23:42:02 +0000
Message-ID: <588440.c7230341550@nixpkgs.nixlore.dev>
In-Reply-To: <588440@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440#issuecomment-7230341550
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127234202.jprNQ8BjNyAj7Y1SWfdrV8n6WERhCyxIrvUglQntbho@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588440`
Commit: `d9031b862ae5d386cdbada670444a0e85b9a9061`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxKernel.packages.linux_6_1.qc71_laptop

  ✅ 7 packages built:

- linuxPackages_xanmod_stable.qc71_laptop (linuxKernel.packages.linux_xanmod_stable.qc71_laptop, linuxKernel.packages.linux_xanmod_latest.qc71_laptop, linuxPackages_xanmod_latest.qc71_laptop)
- linuxKernel.packages.linux_6_6.qc71_laptop
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)
- linuxKernel.packages.linux_6_12.qc71_laptop
- linuxPackages.qc71_laptop (linuxKernel.packages.linux_6_18.qc71_laptop)
- linuxPackages_xanmod.qc71_laptop (linuxKernel.packages.linux_xanmod.qc71_laptop)
- linuxPackages_latest.qc71_laptop (linuxKernel.packages.linux_7_3.qc71_laptop)

---

linuxKernel.packages.linux_6_1.qc71_laptop
<pre>      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /build/source/battery.o
/build/source/battery.c:103:27: error: initialization of &#x27;int (*)(struct power_supply *, struct acpi_battery_hook *)&#x27; from incompatible pointer type &#x27;int (*)(struct power_supply *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  103 |         .add_battery    = qc71_laptop_batt_add,
      |                           ^~~~~~~~~~~~~~~~~~~~
/build/source/battery.c:103:27: note: (near initialization for &#x27;qc71_laptop_batt_hook.add_battery&#x27;)
/build/source/battery.c:80:12: note: &#x27;qc71_laptop_batt_add&#x27; declared here
   80 | static int qc71_laptop_batt_add(struct power_supply *battery)
      |            ^~~~~~~~~~~~~~~~~~~~
/build/source/battery.c:104:27: error: initialization of &#x27;int (*)(struct power_supply *, struct acpi_battery_hook *)&#x27; from incompatible pointer type &#x27;int (*)(struct power_supply *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  104 |         .remove_battery = qc71_laptop_batt_remove,
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
/build/source/battery.c:104:27: note: (near initialization for &#x27;qc71_laptop_batt_hook.remove_battery&#x27;)
/build/source/battery.c:92:12: note: &#x27;qc71_laptop_batt_remove&#x27; declared here
   92 | static int qc71_laptop_batt_remove(struct power_supply *battery)
      |            ^~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [/nix/store/darcvdcxd8nqd56c767ds30hyx9xzis4-linux-6.1.193-dev/lib/modules/6.1.193/source/scripts/Makefile.build:250: /build/source/battery.o] Error 1
make[1]: *** [/nix/store/darcvdcxd8nqd56c767ds30hyx9xzis4-linux-6.1.193-dev/lib/modules/6.1.193/source/Makefile:2040: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/darcvdcxd8nqd56c767ds30hyx9xzis4-linux-6.1.193-dev/lib/modules/6.1.193/build&#x27;
make: *** [Makefile:25: all] Error 2</pre>
