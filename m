From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [aarch64] The sd-image-aarch64 FAT32 partition does not pass `fsck`
Date: Wed, 28 Nov 2018 00:45:02 +0000
Message-ID: <51150.c442274942@nixpkgs.nixlore.dev>
In-Reply-To: <51150@nixpkgs.nixlore.dev>
References: <51150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51150#issuecomment-442274942
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `sudo kpartx -a sd-image-aarch64-linux.img` on a `-w` chmodded sd-image-aarch64.img from @dezgeg's archives.

From the image listed as such:
`sd-image-aarch64-linux.img | 2018-09-13 16:31 | 2.2G`

With [9f96a8541c5a21e80ff6ef4f640627068d17a23bd6cf1ecc6ed92ed634ed733e](https://logs.nix.samueldr.com/nixos/search?q=9f96a8541c5a21e80ff6ef4f640627068d17a23bd6cf1ecc6ed92ed634ed733e) sha256sum.

```
[nix-shell:~/tmp/mobile-nixos]$ sudo kpartx -v -a sd-image-aarch64-linux.img
[sudo] password for samuel:
add map loop0p1 (254:2): 0 245760 linear 7:0 16384
add map loop0p2 (254:3): 0 4344848 linear 7:0 262144

 $ sudo fsck.vfat -vn /dev/mapper/loop0p1
fsck.fat 4.1 (2017-01-24)
Checking we can access the last sector of the filesystem
Boot sector contents:
System ID "mkfs.fat"
Media byte 0xf8 (hard disk)
       512 bytes per logical sector
      2048 bytes per cluster
         4 reserved sectors
First FAT starts at byte 2048 (sector 4)
         2 FATs, 16 bit entries
    122880 bytes per FAT (= 240 sectors)
Root directory starts at byte 247808 (sector 484)
       512 root directory entries
Data area starts at byte 264192 (sector 516)
     61311 data clusters (125564928 bytes)
32 sectors/track, 64 heads
         0 hidden sectors
    245760 sectors total
/EXTLINUX/.
  Start (0) does not point to parent (30)
/NIXOS/.
  Start (0) does not point to parent (20143)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/.
  Start (0) does not point to parent (2117)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/..
  Start (0) does not point to .. (20143)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ZTE/.
  Start (0) does not point to parent (59)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ZTE/..
  Start (0) does not point to .. (2117)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/XILINX/.
  Start (0) does not point to parent (191)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/XILINX/..
  Start (0) does not point to .. (2117)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/synaptics/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/synaptics/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/SPRD/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/SPRD/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/socionext/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/socionext/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ROCKCHIP/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ROCKCHIP/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/RENESAS/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/RENESAS/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/QCOM/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/QCOM/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/NVIDIA/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/NVIDIA/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/MEDIATEK/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/MEDIATEK/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/MARVELL/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/MARVELL/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/LG/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/LG/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/hisilicon/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/hisilicon/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/freescale/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/freescale/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/EXYNOS
  Has a large number of bad entries. (2/5)
  Not dropping it in auto-mode.
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/EXYNOS/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/EXYNOS/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/CAVIUM/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/CAVIUM/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/BROADCOM/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/BROADCOM/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/BROADCOM/STINGRAY/.
  Start (0) does not point to parent (1573)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/BROADCOM/STINGRAY/..
  Start (0) does not point to .. (1605)
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/BROADCOM/northstar2/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/BROADCOM/northstar2/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ARM/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ARM/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/APM/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/APM/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/AMLOGIC/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/AMLOGIC/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/AMD/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/AMD/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ALTERA/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/ALTERA/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/allwinner/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/allwinner/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/AL/.
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
/NIXOS/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/AL/..
  Bad short file name (..).
  Auto-renaming it.
  Renamed to FSCK0000.001
Checking for unused clusters.
Leaving filesystem unchanged.
/dev/mapper/loop0p1: 222 files, 26431/61311 clusters
```
