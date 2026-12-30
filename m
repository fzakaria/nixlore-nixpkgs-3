From: "ksio2124" <ksio2124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Wed, 30 Dec 2026 03:19:40 +0000
Message-ID: <583349.c8208461955@nixpkgs.nixlore.dev>
In-Reply-To: <583349@nixpkgs.nixlore.dev>
References: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349#issuecomment-8208461955
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230031940.jVDiIYmyUkgI4NixLsA277DemaHkJzx6jvzfTMiSW1A@z>

Hi @tomfitzhenry — yes, I've now sent this upstream to `u-boot@lists.u-boot-project.org`:

- **Subject:** `[PATCH] rockchip: rk3328: expand space for decompressed kernel`
- **Message-ID:** `<20261230030118.418535-1-jack@ksio2124.com>`
- **Cc:** Quentin Schulz (`u-boot@0leil.net`), Tom Rini (`trini@konsulko.com`), FUKAUMI Naoki (`naoki@radxa.com`), Kever Yang (`kever.yang@rock-chips.com`)

Following upstream precedent for `rk3399` (`ddb3d7e635c4`) and `rk35xx` (`69b73877f02c`), the upstream patch aligns `rk3328_common.h` with the exact same `ENV_MEM_LAYOUT_SETTINGS` (`kernel_addr_r=0x02000000`, `kernel_comp_addr_r=0x0a000000`, `kernel_comp_size=0x8000000`, `fdt_addr_r=0x12000000`, `fdtoverlay_addr_r=0x12100000`, `ramdisk_addr_r=0x12180000`) instead of `0x10000000`/`0x20000000`, keeping all addresses below 512 MiB. It passed `scripts/checkpatch.pl` with 0 errors/0 warnings, and I hardware-tested the rebuilt U-Boot `2027.01-rc5` image on a 4 GiB ROCK64 v2 booting NixOS (Linux 6.18.60).

I'll focus on getting the patch merged upstream in U-Boot first.
