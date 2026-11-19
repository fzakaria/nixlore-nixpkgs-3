From: "Jack" <jack@ksio2124.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/53] ubootRock64{,v2}: expand space for decompressed kernel
Date: Thu, 19 Nov 2026 16:45:36 +0000
Message-ID: <590520.patch.2a070b3932e8@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/2a070b3932e8fabadd1135be05ebaedf46419a49
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align RK3328 ENV_MEM_LAYOUT_SETTINGS with the upstream layout used by rk3399 (ddb3d7e635c4) and rk35xx (69b73877f02c) so large NixOS kernels do not overlap the initrd while keeping load addresses below 512 MiB.

Sent upstream to u-boot@lists.u-boot-project.org (Message-ID: <20261230030118.418535-1-jack@ksio2124.com>). Hardware-tested on a 4 GiB ROCK64 v2 with U-Boot 2027.01-rc5 booting NixOS (Linux 6.18.60); cross-build verified on nixpkgs 2026.10.

Assisted-by: OpenAI Codex (GPT-6), Antigravity
---
 pkgs/misc/uboot/default.nix                 |  3 +
 pkgs/misc/uboot/rock64-load-addresses.patch | 67 +++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/misc/uboot/rock64-load-addresses.patch

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index d7a3b14013c1..0b607dada90a 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -850,6 +850,8 @@ in
 
   ubootRock64 = buildUBoot {
     defconfig = "rock64-rk3328_defconfig";
+    # Leave room for large NixOS kernels below the initrd load address.
+    extraPatches = [ ./rock64-load-addresses.patch ];
     extraMeta.platforms = [ "aarch64-linux" ];
     env.BL31 = "${armTrustedFirmwareRK3328}/bl31.elf";
     filesToInstall = [
@@ -860,6 +862,7 @@ in
   };
 
   ubootRock64v2 = buildUBoot {
+    extraPatches = [ ./rock64-load-addresses.patch ];
     extraMeta.longDescription = ''
       Boot loader for the Pine64 Rock64 V2.
 
diff --git a/pkgs/misc/uboot/rock64-load-addresses.patch b/pkgs/misc/uboot/rock64-load-addresses.patch
new file mode 100644
index 000000000000..c48c5c41eefb
--- /dev/null
+++ b/pkgs/misc/uboot/rock64-load-addresses.patch
@@ -0,0 +1,67 @@
+From 062b9137b4c3a83c2a1ff909b0ca4e6df884394f Mon Sep 17 00:00:00 2001
+From: Jack <jack@ksio2124.com>
+Date: Tue, 29 Dec 2026 18:59:03 -0800
+Subject: [PATCH] rockchip: rk3328: expand space for decompressed kernel
+
+Fix the following error on a ROCK64 v2 (4 GiB RAM) booting a large
+NixOS kernel (Linux 6.18.60) by using the same ENV_MEM_LAYOUT_SETTINGS
+as rk3399 and rk35xx:
+
+  Moving Image from 0x2080000 to 0x2200000, end=0x6800000
+  ERROR: RD image overlaps OS image (OS=2200000..6800000)
+
+The current defaults place ramdisk_addr_r at 0x06000000, inside the
+relocated kernel range. Aligning rk3328 with rk3399/rk35xx gives 128 MiB
+for the kernel image (0x02000000..0x0a000000) and 128 MiB for the
+compressed kernel buffer (0x0a000000..0x12000000), with fdt_addr_r
+(0x12000000), fdtoverlay_addr_r (0x12100000), and ramdisk_addr_r
+(0x12180000) placed cleanly above while staying below 512 MiB.
+
+The same problem was fixed for rk35xx and rk3399 by:
+
+  commit 69b73877f02c ("rockchip: rk35xx: expand space for decompressed
+  kernel")
+  commit ddb3d7e635c4 ("rockchip: rk3399: expand space for decompressed
+  kernel")
+
+Tested on a ROCK64 v2 (4 GiB RAM) with a rebuilt U-Boot 2027.01-rc5
+image booting NixOS (Linux 6.18.60).
+
+Signed-off-by: Jack <jack@ksio2124.com>
+Tested-by: Jack <jack@ksio2124.com>
+---
+ include/configs/rk3328_common.h | 16 ++++++++--------
+ 1 file changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/include/configs/rk3328_common.h b/include/configs/rk3328_common.h
+index bd2bfe29103..808f8e40d97 100644
+--- a/include/configs/rk3328_common.h
++++ b/include/configs/rk3328_common.h
+@@ -14,16 +14,16 @@
+ #define SDRAM_MAX_SIZE			0xff000000
+ 
+ #define ENV_MEM_LAYOUT_SETTINGS		\
+-	"scriptaddr=0x00500000\0"	\
++	"scriptaddr=0x00c00000\0"	\
+ 	"script_offset_f=0xffe000\0"	\
+ 	"script_size_f=0x2000\0"	\
+-	"pxefile_addr_r=0x00600000\0"	\
+-	"fdt_addr_r=0x01e00000\0"	\
+-	"fdtoverlay_addr_r=0x01f00000\0"	\
+-	"kernel_addr_r=0x02080000\0"	\
+-	"ramdisk_addr_r=0x06000000\0"	\
+-	"kernel_comp_addr_r=0x08000000\0"	\
+-	"kernel_comp_size=0x2000000\0"
++	"pxefile_addr_r=0x00e00000\0"	\
++	"kernel_addr_r=0x02000000\0"	\
++	"kernel_comp_addr_r=0x0a000000\0"	\
++	"fdt_addr_r=0x12000000\0"	\
++	"fdtoverlay_addr_r=0x12100000\0"	\
++	"ramdisk_addr_r=0x12180000\0"	\
++	"kernel_comp_size=0x8000000\0"
+ 
+ #define CFG_EXTRA_ENV_SETTINGS		\
+ 	"fdtfile=" CONFIG_DEFAULT_FDT_FILE "\0"	\
+-- 
+2.56.1
+
