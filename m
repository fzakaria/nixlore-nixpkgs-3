From: "Allen Short" <ashort@mozilla.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdgpu-pro: 17.40 -> 18.30
Date: Mon, 17 Sep 2018 01:25:43 +0000
Message-ID: <46765.patch.e35666dc9d85@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765/commits/e35666dc9d85cd0e7988e756b7ce9eb23d1a77a4
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires at least 4.15 kernel; I've updated it to work with 4.18.
---
 nixos/modules/hardware/video/amdgpu-pro.nix   |   2 +-
 pkgs/os-specific/linux/amdgpu-pro/default.nix |  29 ++--
 .../0001-fix-warnings-for-Werror.patch        | 161 +++++++++++-------
 .../patches/0002-drop-drm_edid_to_eld.patch   |  52 ++++++
 .../0002-fix-sketchy-int-ptr-warning.patch    |  25 ---
 .../patches/0003-disable-firmware-copy.patch  |   4 +-
 .../patches/0004-device-link-hda.patch        |  20 +++
 .../linux/amdgpu-pro/patches/0005-pci.patch   |  11 ++
 8 files changed, 203 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/os-specific/linux/amdgpu-pro/patches/0002-drop-drm_edid_to_eld.patch
 delete mode 100644 pkgs/os-specific/linux/amdgpu-pro/patches/0002-fix-sketchy-int-ptr-warning.patch
 create mode 100644 pkgs/os-specific/linux/amdgpu-pro/patches/0004-device-link-hda.patch
 create mode 100644 pkgs/os-specific/linux/amdgpu-pro/patches/0005-pci.patch

diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
index 50af022b93c8..ed60aad1047f 100644
--- a/nixos/modules/hardware/video/amdgpu-pro.nix
+++ b/nixos/modules/hardware/video/amdgpu-pro.nix
@@ -15,7 +15,7 @@ let
 
   opengl = config.hardware.opengl;
 
-  kernel = pkgs.linux_4_9.override {
+  kernel = pkgs.linux_4_18.override {
     extraConfig = ''
       KALLSYMS_ALL y
     '';
diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
index b72944a49eb1..f96a08ed4260 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-pro/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, elfutils
+{ stdenv, fetchurl, elfutils, libelf, xz
 , xorg, patchelf, openssl, libdrm, udev
 , libxcb, libxshmfence, epoxy, perl, zlib
 , ncurses
@@ -28,9 +28,9 @@ let
 
 in stdenv.mkDerivation rec {
 
-  version = "17.40";
+  version = "18.30";
   pname = "amdgpu-pro";
-  build = "${version}-492261";
+  build = "${version}-641594";
 
   libCompatDir = "/run/lib/${libArch}";
 
@@ -39,8 +39,8 @@ in stdenv.mkDerivation rec {
   src = fetchurl {
     url =
     "https://www2.ati.com/drivers/linux/ubuntu/amdgpu-pro-${build}.tar.xz";
-    sha256 = "1c073lp9cq1rc2mddky2r0j2dv9dd167qj02visz37vwaxbm2r5h";
-    curlOpts = "--referer http://support.amd.com/en-us/kb-articles/Pages/AMD-Radeon-GPU-PRO-Linux-Beta-Driver%e2%80%93Release-Notes.aspx";
+    sha256 = "18qhfcnbqpv0pal1iyfl7rs7wcx7fa5q6ac132pvqzxi7jnyqayh";
+    curlOpts = "--referer https://www.amd.com/en/support/kb/release-notes/rn-prorad-lin-18-30";
   };
 
   hardeningDisable = [ "pic" "format" ];
@@ -57,8 +57,10 @@ in stdenv.mkDerivation rec {
 
   modulePatches = optionals (!libsOnly) ([
     ./patches/0001-fix-warnings-for-Werror.patch
-    ./patches/0002-fix-sketchy-int-ptr-warning.patch
+    ./patches/0002-drop-drm_edid_to_eld.patch
     ./patches/0003-disable-firmware-copy.patch
+    ./patches/0004-device-link-hda.patch
+    ./patches/0005-pci.patch
   ]);
 
   patchPhase = optionalString (!libsOnly) ''
@@ -88,6 +90,9 @@ in stdenv.mkDerivation rec {
   modules = [
     "amd/amdgpu/amdgpu.ko"
     "amd/amdkcl/amdkcl.ko"
+    "amd/amdkfd/amdkfd.ko"
+    "amd/lib/amdchash.ko"
+    "scheduler/amd-sched.ko"
     "ttm/amdttm.ko"
   ];
 
@@ -121,12 +126,15 @@ in stdenv.mkDerivation rec {
     pushd opt/amdgpu-pro
   '' + optionalString (!libsOnly && stdenv.is64bit) ''
     cp -r bin $out/bin
+    for f in `find ../amdgpu/bin/ -type f`; do cp $f $out/bin; done
   '' + ''
     cp -r include $out/include
-    cp -r share/* $out/share
+    cp -r ../amdgpu/lib/${libArch}/* $out/lib
     cp -r lib/${libArch}/* $out/lib
   '' + optionalString (!libsOnly) ''
     mv lib/xorg $out/lib/xorg
+    cp -r ../amdgpu/lib/xorg/* $out/lib/xorg
+
   '' + ''
     popd
 
@@ -138,7 +146,7 @@ in stdenv.mkDerivation rec {
     interpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
     libPath="$out/lib:$out/lib/gbm:$depLibPath"
   '' + optionalString (!libsOnly && stdenv.is64bit) ''
-    for prog in clinfo modetest vbltest kms-universal-planes kms-steal-crtc modeprint amdgpu_test kmstest proptest; do
+    for prog in clinfo modetest vbltest kms-universal-planes kms-steal-crtc modeprint amdgpu_test kmstest proptest wayland-scanner; do
       patchelf --interpreter "$interpreter" --set-rpath "$libPath" "$out/bin/$prog"
     done
   '' + ''
@@ -154,17 +162,18 @@ in stdenv.mkDerivation rec {
     for lib in libEGL.so.1 libGL.so.1.2 ${optionalString (!libsOnly) "xorg/modules/extensions/libglx.so"} dri/amdgpu_dri.so libamdocl${bitness}.so; do
       perl -pi -e 's:${libReplaceDir}:${libCompatDir}:g' "$out/lib/$lib"
     done
-    for lib in dri/amdgpu_dri.so libdrm_amdgpu.so.1.0.0 libgbm_amdgpu.so.1.0.0 libkms_amdgpu.so.1.0.0 libamdocl${bitness}.so; do
+    for lib in dri/amdgpu_dri.so libdrm_amdgpu.so.1.0.0 libgbm.so.1.0.0 libkms.so.1.0.0 libamdocl${bitness}.so; do
       perl -pi -e 's:/opt/amdgpu-pro/:/run/amdgpu-pro/:g' "$out/lib/$lib"
     done
     substituteInPlace "$out/share/vulkan/icd.d/amd_icd${bitness}.json" --replace "/opt/amdgpu-pro/lib/${libArch}" "$out/lib"
   '' + optionalString (!libsOnly) ''
-    for lib in drivers/modesetting_drv.so libglamoregl.so; do
+    for lib in libglamoregl.so; do
       patchelf --add-needed $out/lib/libhack-xreallocarray.so $out/lib/xorg/modules/$lib
     done
   '';
 
   buildInputs = [
+    libelf
     patchelf
     perl
   ];
diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0001-fix-warnings-for-Werror.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0001-fix-warnings-for-Werror.patch
index ecde6401ac18..d66f4360258d 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/patches/0001-fix-warnings-for-Werror.patch
+++ b/pkgs/os-specific/linux/amdgpu-pro/patches/0001-fix-warnings-for-Werror.patch
@@ -1,71 +1,106 @@
-From 9167d76c435a7c1df7954f0fbe5cc6d083f8ed2f Mon Sep 17 00:00:00 2001
-From: David McFarland <corngood@gmail.com>
-Date: Mon, 6 Feb 2017 22:13:49 -0400
-Subject: [PATCH 1/3] fix warnings for Werror
-
----
- amd/amdgpu/amdgpu_device.c         | 4 ++--
- amd/amdgpu/amdgpu_sa.c             | 2 +-
- amd/display/dc/bios/bios_parser2.c | 8 ++++----
- 3 files changed, 7 insertions(+), 7 deletions(-)
-
-diff --git a/amd/amdgpu/amdgpu_device.c b/amd/amdgpu/amdgpu_device.c
-index fc1c543..186e06d 100644
---- a/amd/amdgpu/amdgpu_device.c
-+++ b/amd/amdgpu/amdgpu_device.c
-@@ -3164,7 +3164,7 @@ void amdgpu_debugfs_cleanup(struct drm_minor *minor)
- 	struct drm_info_node *node, *tmp;
+--- a/amd/amdgpu/amdgpu_object.c	2018-09-16 16:47:03.064207452 -0500
++++ b/amd/amdgpu/amdgpu_object.c	2018-09-16 16:50:11.651998695 -0500
+@@ -67,7 +67,6 @@
+ {
+ 	struct amdgpu_device *adev = amdgpu_ttm_adev(tbo->bdev);
+ 	struct amdgpu_bo *bo = ttm_to_amdgpu_bo(tbo);
+-	u64 offset;
  
- 	if (!&minor->debugfs_root)
--		return 0;
-+		return;
+ 	if (bo->tbo.mem.mem_type == AMDGPU_PL_DGMA_IMPORT)
+ 		kfree(tbo->mem.bus.addr);
+--- a/amd/amdgpu/amdgpu_sa.c	2018-09-16 16:57:23.509540639 -0500
++++ b/amd/amdgpu/amdgpu_sa.c	2018-09-16 16:59:28.658527051 -0500
+@@ -388,13 +388,8 @@
+ 			   soffset, eoffset, eoffset - soffset);
  
- 	mutex_lock(&minor->debugfs_lock);
- 	list_for_each_entry_safe(node, tmp,
-@@ -3175,7 +3175,7 @@ void amdgpu_debugfs_cleanup(struct drm_minor *minor)
- 	}
- 	mutex_unlock(&minor->debugfs_lock);
- 
--	return 0;
-+	return;
- }
- #endif
- 
-diff --git a/amd/amdgpu/amdgpu_sa.c b/amd/amdgpu/amdgpu_sa.c
-index 7206b34..8b7123c 100644
---- a/amd/amdgpu/amdgpu_sa.c
-+++ b/amd/amdgpu/amdgpu_sa.c
-@@ -430,7 +430,7 @@ void amdgpu_sa_bo_dump_debug_info(struct amdgpu_sa_manager *sa_manager,
  		if (i->fence)
- #if defined(BUILD_AS_DKMS)
- 			seq_printf(m, " protected by 0x%08x on context %d",
+-#if defined(BUILD_AS_DKMS)
+-			seq_printf(m, " protected by 0x%08x on context %d",
 -					i->fence->seqno, i->fence->context);
-+					i->fence->seqno, (int)i->fence->context);
- #else
+-#else
  			seq_printf(m, " protected by 0x%08x on context %llu",
  				   i->fence->seqno, i->fence->context);
-diff --git a/amd/display/dc/bios/bios_parser2.c b/amd/display/dc/bios/bios_parser2.c
-index 86fce5a..99681c5 100644
---- a/amd/display/dc/bios/bios_parser2.c
-+++ b/amd/display/dc/bios/bios_parser2.c
-@@ -1326,13 +1326,13 @@ static enum bp_result get_embedded_panel_info_v2_1(
- 	info->lcd_timing.misc_info.VERTICAL_CUT_OFF = 0;
+-#endif
+ 
+ 		seq_printf(m, "\n");
+ 	}
+--- a/amd/amdgpu/amdgpu_vm.c	2018-09-16 17:17:56.296455364 -0500
++++ b/amd/amdgpu/amdgpu_vm.c	2018-09-16 17:20:43.256411573 -0500
+@@ -1608,8 +1608,9 @@
+ 				break;
+ 			}
+ 		} else if (flags & AMDGPU_PTE_VALID) {
+-			addr += vram_base_offset;
++			addr = vram_base_offset;
+ 			addr += pfn << PAGE_SHIFT;
++                        max_entries = S64_MAX;
+ 		} else {
+ 			addr = 0;
+ 			max_entries = S64_MAX;
+--- a/amd/amdgpu/amdgpu_uvd.c	2018-09-16 17:28:17.699091406 -0500
++++ b/amd/amdgpu/amdgpu_uvd.c	2018-09-16 17:39:03.890161490 -0500
+@@ -222,6 +222,9 @@
+ 		enc_major = (le32_to_cpu(hdr->ucode_version) >> 30) & 0x3;
+ 		DRM_INFO("Found UVD firmware ENC: %hu.%hu DEC: .%hu Family ID: %hu\n",
+ 			enc_major, enc_minor, dec_minor, family_id);
++                /* just to silence the warning */
++                version_major = 0;
++                version_minor = 0;
+ 	}
+ 
+ 	/*
+--- a/amd/amdgpu/amdgpu_amdkfd.c	2018-09-16 17:48:42.474615215 -0500
++++ b/amd/amdgpu/amdgpu_amdkfd.c	2018-09-16 17:48:50.959812404 -0500
+@@ -20,8 +20,6 @@
+  * OTHER DEALINGS IN THE SOFTWARE.
+  */
+ 
+-#define pr_fmt(fmt) "kfd2kgd: " fmt
+-
+ #include "amdgpu_amdkfd.h"
+ #include <linux/dma-buf.h>
+ #include <drm/drmP.h>
+--- a/amd/amdgpu/amdgpu_amdkfd_gfx_v7.c	2018-09-16 17:48:42.474615215 -0500
++++ b/amd/amdgpu/amdgpu_amdkfd_gfx_v7.c	2018-09-16 17:48:50.959812404 -0500
+@@ -20,8 +20,6 @@
+  * OTHER DEALINGS IN THE SOFTWARE.
+  */
+ 
+-#define pr_fmt(fmt) "kfd2kgd: " fmt
+-
+ #include <linux/fdtable.h>
+ #include <linux/uaccess.h>
+ #include <linux/firmware.h>
+--- a/amd/amdgpu/amdgpu_amdkfd_gfx_v8.c	2018-09-16 17:48:42.474615215 -0500
++++ b/amd/amdgpu/amdgpu_amdkfd_gfx_v8.c	2018-09-16 17:48:50.959812404 -0500
+@@ -20,8 +20,6 @@
+  * OTHER DEALINGS IN THE SOFTWARE.
+  */
+ 
+-#define pr_fmt(fmt) "kfd2kgd: " fmt
+-
+ #include <linux/module.h>
+ #include <linux/fdtable.h>
+ #include <linux/uaccess.h>
+--- a/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c	2018-09-16 17:48:42.474615215 -0500
++++ b/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c	2018-09-16 17:48:50.959812404 -0500
+@@ -20,8 +20,6 @@
+  * OTHER DEALINGS IN THE SOFTWARE.
+  */
  
- 	info->lcd_timing.misc_info.H_REPLICATION_BY2 =
--		lvds->lcd_timing.miscinfo & ATOM_H_REPLICATIONBY2;
-+		(lvds->lcd_timing.miscinfo & ATOM_H_REPLICATIONBY2) != 0;
- 	info->lcd_timing.misc_info.V_REPLICATION_BY2 =
--		lvds->lcd_timing.miscinfo & ATOM_V_REPLICATIONBY2;
-+		(lvds->lcd_timing.miscinfo & ATOM_V_REPLICATIONBY2) != 0;
- 	info->lcd_timing.misc_info.COMPOSITE_SYNC =
--		lvds->lcd_timing.miscinfo & ATOM_COMPOSITESYNC;
-+		(lvds->lcd_timing.miscinfo & ATOM_COMPOSITESYNC) != 0;
- 	info->lcd_timing.misc_info.INTERLACE =
--		lvds->lcd_timing.miscinfo & ATOM_INTERLACE;
-+		(lvds->lcd_timing.miscinfo & ATOM_INTERLACE) != 0;
+-#define pr_fmt(fmt) "kfd2kgd: " fmt
+-
+ #include <linux/module.h>
+ #include <linux/fdtable.h>
+ #include <linux/uaccess.h>
+--- a/amd/amdgpu/amdgpu_amdkfd_gpuvm.c	2018-09-16 17:48:42.474615215 -0500
++++ b/amd/amdgpu/amdgpu_amdkfd_gpuvm.c	2018-09-16 17:48:50.959812404 -0500
+@@ -20,8 +20,6 @@
+  * OTHER DEALINGS IN THE SOFTWARE.
+  */
  
- 	/* not provided by VBIOS*/
- 	info->lcd_timing.misc_info.DOUBLE_CLOCK = 0;
--- 
-2.15.1
-
+-#define pr_fmt(fmt) "kfd2kgd: " fmt
+-
+ #include <linux/list.h>
+ #if LINUX_VERSION_CODE >= KERNEL_VERSION(4, 11, 0)
+ #include <linux/sched/mm.h>
diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0002-drop-drm_edid_to_eld.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0002-drop-drm_edid_to_eld.patch
new file mode 100644
index 000000000000..000df5a566bb
--- /dev/null
+++ b/pkgs/os-specific/linux/amdgpu-pro/patches/0002-drop-drm_edid_to_eld.patch
@@ -0,0 +1,52 @@
+diff --git a/amd/amdgpu/amdgpu_connectors.c b//amd/amdgpu/amdgpu_connectors.c
+index f51b41f094ef..126be9e0f05f 100644
+--- a/amd/amdgpu/amdgpu_connectors.c
++++ b/amd/amdgpu/amdgpu_connectors.c
+@@ -358,7 +358,6 @@ static int amdgpu_connector_ddc_get_modes(struct drm_connector *connector)
+ 	if (amdgpu_connector->edid) {
+ 		drm_mode_connector_update_edid_property(connector, amdgpu_connector->edid);
+ 		ret = drm_add_edid_modes(connector, amdgpu_connector->edid);
+-		drm_edid_to_eld(connector, amdgpu_connector->edid);
+ 		return ret;
+ 	}
+ 	drm_mode_connector_update_edid_property(connector, NULL);
+--- a/amd/display/amdgpu_dm/amdgpu_dm.c	2018-09-16 19:12:08.487358135 -0500
++++ b/amd/display/amdgpu_dm/amdgpu_dm.c	2018-09-16 19:12:31.264884418 -0500
+@@ -3901,8 +3901,6 @@
+ 		amdgpu_dm_connector->num_modes =
+ 				drm_add_edid_modes(connector, edid);
+ 
+-		drm_edid_to_eld(connector, edid);
+-
+ 		amdgpu_dm_get_native_mode(connector);
+ 	} else {
+ 		amdgpu_dm_connector->num_modes = 0;
+--- a/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c	2018-09-16 19:17:26.616749338 -0500
++++ b/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c	2018-09-16 19:24:05.875106832 -0500
+@@ -196,17 +196,6 @@
+ 	.atomic_get_property = amdgpu_dm_connector_atomic_get_property
+ };
+ 
+-static int dm_connector_update_modes(struct drm_connector *connector,
+-				struct edid *edid)
+-{
+-	int ret;
+-
+-	ret = drm_add_edid_modes(connector, edid);
+-	drm_edid_to_eld(connector, edid);
+-
+-	return ret;
+-}
+-
+ void dm_dp_mst_dc_sink_create(struct drm_connector *connector)
+ {
+ 	struct amdgpu_dm_connector *aconnector = to_amdgpu_dm_connector(connector);
+@@ -247,7 +236,7 @@
+ 	int ret = 0;
+ 
+ 	if (!aconnector)
+-		return dm_connector_update_modes(connector, NULL);
++		return drm_add_edid_modes(connector, NULL);
+ 
+ 	if (!aconnector->edid) {
+ 		struct edid *edid;
diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0002-fix-sketchy-int-ptr-warning.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0002-fix-sketchy-int-ptr-warning.patch
deleted file mode 100644
index 20f429757a51..000000000000
--- a/pkgs/os-specific/linux/amdgpu-pro/patches/0002-fix-sketchy-int-ptr-warning.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From a07ee5dec35ca24a013a6638543ef5030b2bab40 Mon Sep 17 00:00:00 2001
-From: David McFarland <corngood@gmail.com>
-Date: Tue, 9 Jan 2018 21:45:33 -0400
-Subject: [PATCH 2/3] fix sketchy int->ptr warning
-
----
- amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
-index d0f091b..707815a 100644
---- a/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
-+++ b/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
-@@ -236,7 +236,7 @@ bool dm_helpers_dp_mst_write_payload_allocation_table(
- 		pbn = drm_dp_calc_pbn_mode(clock, bpp);
- 
- 		slots = drm_dp_find_vcpi_slots(mst_mgr, pbn);
--		ret = drm_dp_mst_allocate_vcpi(mst_mgr, mst_port, pbn, slots);
-+		ret = drm_dp_mst_allocate_vcpi(mst_mgr, mst_port, pbn, &slots);
- 
- 		if (!ret)
- 			return false;
--- 
-2.15.1
-
diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0003-disable-firmware-copy.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0003-disable-firmware-copy.patch
index 0091c471680c..39de49e7a39c 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/patches/0003-disable-firmware-copy.patch
+++ b/pkgs/os-specific/linux/amdgpu-pro/patches/0003-disable-firmware-copy.patch
@@ -18,8 +18,8 @@ index e7b8a32..bad8f25 100755
 -
 -FW_DIR="/lib/firmware/$KERNELVER"
 -mkdir -p $FW_DIR
--cp -ar /usr/src/amdgpu-17.40-492261/firmware/radeon $FW_DIR
--cp -ar /usr/src/amdgpu-17.40-492261/firmware/amdgpu $FW_DIR
+-cp -ar /usr/src/amdgpu-18.30-641594/firmware/radeon $FW_DIR
+-cp -ar /usr/src/amdgpu-18.30-641594/firmware/amdgpu $FW_DIR
 -- 
 2.15.1
 
diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0004-device-link-hda.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0004-device-link-hda.patch
new file mode 100644
index 000000000000..4e33ddb527e6
--- /dev/null
+++ b/pkgs/os-specific/linux/amdgpu-pro/patches/0004-device-link-hda.patch
@@ -0,0 +1,20 @@
+diff --git a/amd/amdgpu/amdgpu_drv.c b/amd/amdgpu/amdgpu_drv.c
+index 50afcf65181a..ba4335fd4f65 100644
+--- a/amd/amdgpu/amdgpu_drv.c
++++ b/amd/amdgpu/amdgpu_drv.c
+@@ -720,7 +720,6 @@ static int amdgpu_pmops_runtime_suspend(struct device *dev)
+ 
+ 	drm_dev->switch_power_state = DRM_SWITCH_POWER_CHANGING;
+ 	drm_kms_helper_poll_disable(drm_dev);
+-	vga_switcheroo_set_dynamic_switch(pdev, VGA_SWITCHEROO_OFF);
+ 
+ 	ret = amdgpu_device_suspend(drm_dev, false, false);
+ 	pci_save_state(pdev);
+@@ -757,7 +756,6 @@ static int amdgpu_pmops_runtime_resume(struct device *dev)
+ 
+ 	ret = amdgpu_device_resume(drm_dev, false, false);
+ 	drm_kms_helper_poll_enable(drm_dev);
+-	vga_switcheroo_set_dynamic_switch(pdev, VGA_SWITCHEROO_ON);
+ 	drm_dev->switch_power_state = DRM_SWITCH_POWER_ON;
+ 	return 0;
+ }
diff --git a/pkgs/os-specific/linux/amdgpu-pro/patches/0005-pci.patch b/pkgs/os-specific/linux/amdgpu-pro/patches/0005-pci.patch
new file mode 100644
index 000000000000..020dc6f2d43a
--- /dev/null
+++ b/pkgs/os-specific/linux/amdgpu-pro/patches/0005-pci.patch
@@ -0,0 +1,11 @@
+--- a/amd/amdkcl/kcl_pci.c	2018-09-17 11:48:14.257542945 -0500
++++ b/amd/amdkcl/kcl_pci.c	2018-09-17 12:18:37.921341917 -0500
+@@ -1,7 +1,7 @@
+ #include <kcl/kcl_pci.h>
+ #include <linux/version.h>
+ 
+-#if defined(BUILD_AS_DKMS)
++#if defined(BUILD_AS_DKMS) && LINUX_VERSION_CODE < KERNEL_VERSION(4, 16, 0)
+ 
+ /**
+  * pci_enable_atomic_ops_to_root - enable AtomicOp requests to root port
