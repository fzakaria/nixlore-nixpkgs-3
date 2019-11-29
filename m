From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: use upstream U-Boot
Date: Fri, 29 Nov 2019 11:26:18 +0000
Message-ID: <74580.c559759696@nixpkgs.nixlore.dev>
In-Reply-To: <74580@nixpkgs.nixlore.dev>
References: <74580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74580#issuecomment-559759696
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me with:

```
builder for '/nix/store/1ygc1377fh5kxxmra7vd19r53v5l1f15-uboot-rock64-rk3328_defconfig-2019.10.drv' failed with exit code 2; last 10 log lines:
    COPY    u-boot.dtb
    MKIMAGE u-boot-dtb.img
    MKIMAGE tpl/u-boot-tpl.img
    CAT     idbloader.img
    CFGCHK  u-boot.cfg
  ./"arch/arm/mach-rockchip/make_fit_atf.py" \
  arch/arm/dts/rk3328-rock64.dtb > u-boot.its
  /nix/store/bk9y5mzvj50snn0kr02k9fw6pffmz9z6-bash-4.4-p23/bin/bash: ./arch/arm/mach-rockchip/make_fit_atf.py: /usr/bin/env: bad interpreter: No such file or directory
```

If I add a `patchShebangs arch/arm/mach-rockchip`, it works fine.
