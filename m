From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Wed, 13 Dec 2017 04:16:44 +0000
Message-ID: <32553.c351277566@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553#issuecomment-351277566
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Just" copying the .dts, and the includes, makes it not build anymore.

```
Error: arch/arm/dts/sun50i-a64-pine64.dts:75.1-6 Label or path emac not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:94.1-6 Label or path mdio not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:120.1-7 Label or path r_rsb not found
Error: arch/arm/dts/axp803.dtsi:48.1-8 Label or path axp803 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:133.1-11 Label or path reg_aldo2 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:140.1-11 Label or path reg_aldo3 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:147.1-11 Label or path reg_dc1sw not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:151.1-11 Label or path reg_dcdc1 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:158.1-11 Label or path reg_dcdc2 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:172.1-11 Label or path reg_dcdc5 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:179.1-11 Label or path reg_dcdc6 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:186.1-11 Label or path reg_dldo1 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:192.1-11 Label or path reg_dldo2 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:198.1-11 Label or path reg_dldo4 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:204.1-11 Label or path reg_eldo1 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:210.1-11 Label or path reg_fldo1 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:221.1-11 Label or path reg_fldo2 not found
Error: arch/arm/dts/sun50i-a64-pine64.dts:228.1-13 Label or path reg_rtc_ldo not found
FATAL ERROR: Syntax error parsing input tree
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:75.1-6 Label or path emac not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:94.1-6 Label or path mdio not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:120.1-7 Label or path r_rsb not found
Error: arch/arm/dts/axp803.dtsi:48.1-8 Label or path axp803 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:133.1-11 Label or path reg_aldo2 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:140.1-11 Label or path reg_aldo3 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:147.1-11 Label or path reg_dc1sw not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:151.1-11 Label or path reg_dcdc1 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:158.1-11 Label or path reg_dcdc2 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:172.1-11 Label or path reg_dcdc5 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:179.1-11 Label or path reg_dcdc6 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:186.1-11 Label or path reg_dldo1 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:192.1-11 Label or path reg_dldo2 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:198.1-11 Label or path reg_dldo4 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:204.1-11 Label or path reg_eldo1 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:210.1-11 Label or path reg_fldo1 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:221.1-11 Label or path reg_fldo2 not found
Error: arch/arm/dts/.sun50i-a64-pine64.dtb.pre.tmp:228.1-13 Label or path reg_rtc_ldo not found
```

Not knowing much about device trees, I really don't know what labels or paths not being found means.

* * *

I've been familiarizing myself with u-boot this evening, and have found out that [I was indeed correct in assuming](http://git.denx.de/?p=u-boot.git;a=blob;f=include/configs/sunxi-common.h;h=26f889dd3eed2cb800b73d05c4bfda51fdc64743;hb=HEAD#l504) that it loads the file according to what `CONFIG_DEFAULT_DEVICE_TREE` is set to. I've looked briefly at alternatives, but it seems that `fdtfile` is not really overridable at build time because of the way it is handled in `sunxi-common.h`.

Unless you know some magic or have other tips related to u-boot, I'll be looking into contributing the minor, but impactful copied file change.
