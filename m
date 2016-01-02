From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ati-drivers : 15.7 -> 15.12
Date: Sat, 02 Jan 2016 14:34:58 +0000
Message-ID: <12090.patch.0b2a72c2e121@nixpkgs.nixlore.dev>
In-Reply-To: <12090@nixpkgs.nixlore.dev>
References: <12090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12090/commits/0b2a72c2e121f0b2e34b6daad431d42662a8573e
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ati_unfree - AMD radeon crimson release update
This update and set of patches enables the latest AMD radeon driver in nixos.
The patches mainly allow building upto (and hopefully beyond) linux kernel 4.3.
While this all seems good and well - there is a matter which will need discussion or a solution to.
As of this update, AMD are dropping support for pre-GCN cards - mainly
the Radeons of series 5000 and 6000. Those cards are about 5 years old now.
In order for nixos to continue to support those cards, the version of this package
previous will still work with those cards but that version does not compile past linux 4.1.
So - does this update need forking out into a new package in order to continue support for
pre-GCN cards? (linux 4.1 is a long term support kernel.)
Is the extra work worth it or should the pre-GCN support be dropped?
If pre-GCN support is to be dropped, please take this merge as is.
If support for pre-GCN is to be maintained, would one of the maintainers of this package please
come up with a solution?
---
 .../linux/ati-drivers/4.3-gentoo-mtrr.patch   | 27 +++++
 .../ati-drivers/4.3-kolasa-seq_printf.patch   | 16 +++
 pkgs/os-specific/linux/ati-drivers/builder.sh | 17 +++-
 .../linux/ati-drivers/crimson_i686_xg.patch   | 12 +++
 .../os-specific/linux/ati-drivers/default.nix | 29 ++++--
 .../linux/ati-drivers/fglrx_gpl_symbol.patch  | 11 +++
 .../linux/ati-drivers/grsec_arch.patch        | 70 +++++++++++++
 .../linux/ati-drivers/kernel-api-fixes.patch  | 99 -------------------
 .../lano1106_fglrx_intel_iommu.patch          | 11 +++
 .../ati-drivers/lano1106_kcl_agp_13_4.patch   | 90 +++++++++++++++++
 .../linux/ati-drivers/makefile_compat.patch   | 10 ++
 11 files changed, 283 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/os-specific/linux/ati-drivers/4.3-gentoo-mtrr.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/4.3-kolasa-seq_printf.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/crimson_i686_xg.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/fglrx_gpl_symbol.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/grsec_arch.patch
 delete mode 100644 pkgs/os-specific/linux/ati-drivers/kernel-api-fixes.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/lano1106_fglrx_intel_iommu.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/lano1106_kcl_agp_13_4.patch
 create mode 100644 pkgs/os-specific/linux/ati-drivers/makefile_compat.patch

diff --git a/pkgs/os-specific/linux/ati-drivers/4.3-gentoo-mtrr.patch b/pkgs/os-specific/linux/ati-drivers/4.3-gentoo-mtrr.patch
new file mode 100644
index 000000000000..86d7ffc3cc2b
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/4.3-gentoo-mtrr.patch
@@ -0,0 +1,27 @@
+--- 15.9/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-09-09 00:57:14.000000000 +0200
++++ 15.9/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-11-03 19:00:09.121884973 +0100
+@@ -3412,7 +3412,11 @@
+ int ATI_API_CALL KCL_MEM_MTRR_AddRegionWc(unsigned long base, unsigned long size)
+ {
+ #ifdef CONFIG_MTRR
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(4,3,0)
++    return arch_phys_wc_add(base, size);
++#else
+     return mtrr_add(base, size, MTRR_TYPE_WRCOMB, 1);
++#endif
+ #else /* !CONFIG_MTRR */
+     return -EPERM;
+ #endif /* !CONFIG_MTRR */
+@@ -3421,7 +3425,12 @@
+ int ATI_API_CALL KCL_MEM_MTRR_DeleteRegion(int reg, unsigned long base, unsigned long size)
+ {
+ #ifdef CONFIG_MTRR
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(4,3,0)
++    arch_phys_wc_del(reg);
++    return reg;
++#else
+     return mtrr_del(reg, base, size);
++#endif
+ #else /* !CONFIG_MTRR */
+     return -EPERM;
+ #endif /* !CONFIG_MTRR */
diff --git a/pkgs/os-specific/linux/ati-drivers/4.3-kolasa-seq_printf.patch b/pkgs/os-specific/linux/ati-drivers/4.3-kolasa-seq_printf.patch
new file mode 100644
index 000000000000..6cd08a93acad
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/4.3-kolasa-seq_printf.patch
@@ -0,0 +1,16 @@
+--- 15.9/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-09-09 00:57:14.000000000 +0200
++++ 15.9b/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-11-02 21:02:06.124639919 +0100
+@@ -623,8 +623,13 @@
+ 
+     len = snprintf(buf, request, "%d\n", major);
+ #else
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(4,3,0)
++    seq_printf(m, "%d\n", major);
++    len = 0;
++#else
+     len = seq_printf(m, "%d\n", major);
+ #endif
++#endif
+ 
+     KCL_DEBUG1(FN_FIREGL_PROC, "return len=%i\n",len);
+ 
diff --git a/pkgs/os-specific/linux/ati-drivers/builder.sh b/pkgs/os-specific/linux/ati-drivers/builder.sh
index 520f20e2ed6e..7c48c65d7cd6 100644
--- a/pkgs/os-specific/linux/ati-drivers/builder.sh
+++ b/pkgs/os-specific/linux/ati-drivers/builder.sh
@@ -11,10 +11,17 @@ mkdir fglrx
 cd fglrx
 unzip $src
 cd ..
-run_file=$(echo fglrx/amd-driver-installer-*)
+run_file=$(echo fglrx/fglrx*/amd-driver-installer-*)
 sh $run_file --extract .
 
-eval "$patchPhase"
+eval "$patchPhase1"
+eval "$patchPhase2"
+eval "$patchPhase3"
+eval "$patchPhase4"
+eval "$patchPhase5"
+eval "$patchPhase6"
+eval "$patchPhase7"
+eval "$patchPhase8"
 
 case "$system" in
   x86_64-linux)
@@ -182,7 +189,6 @@ fi
 
   cp -r $TMP/arch/$arch/usr/$lib_arch/* $out/lib
 
-  # cp -r $TMP/arch/$arch/usr/$lib_arch/* $out/lib
   ln -s libatiuki.so.1.0 $out/lib/libatiuki.so.1
   ln -s fglrx-libGL.so.1.2 $out/lib/libGL.so.1
   ln -s fglrx-libGL.so.1.2 $out/lib/libGL.so
@@ -190,7 +196,6 @@ fi
   ln -s libfglrx_gamma.so.1.0 $out/lib/libfglrx_gamma.so.1
   # make xorg use the ati version
   ln -s $out/lib/xorg/modules/extensions/{fglrx/fglrx-libglx.so,libglx.so}
-
   # Correct some paths that are hardcoded into binary libs.
   if [ "$arch" ==  "x86_64" ]; then
     for lib in \
@@ -226,8 +231,12 @@ fi
   fi
 
   # libstdc++ and gcc are needed by some libs
+  patchelf --remove-needed libX11.so.6 $out/lib/dri/fglrx_dri.so
+  patchelf --remove-needed libX11.so.6 $out/lib/fglrx_dri.so
   patchelf --set-rpath $gcc/$lib_arch $out/lib/libatiadlxx.so
   patchelf --set-rpath $gcc/$lib_arch $out/lib/xorg/modules/glesx.so
+  patchelf --set-rpath $gcc/$lib_arch/ $out/lib/dri/fglrx_dri.so
+  patchelf --set-rpath $gcc/$lib_arch/ $out/lib/libaticaldd.so
 }
 
 if test -z "$libsOnly"; then
diff --git a/pkgs/os-specific/linux/ati-drivers/crimson_i686_xg.patch b/pkgs/os-specific/linux/ati-drivers/crimson_i686_xg.patch
new file mode 100644
index 000000000000..e3ce379f33d2
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/crimson_i686_xg.patch
@@ -0,0 +1,12 @@
+--- 15.11/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-11-21 00:35:38.000000000 +0100
++++ 15.11b/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-11-24 22:28:02.113843493 +0100
+@@ -1714,6 +1714,9 @@
+ 
+ #if defined(__i386__) 
+ #ifndef __HAVE_ARCH_CMPXCHG
++#ifndef __xg
++#define __xg(x) ((volatile long *)(x))
++#endif
+ static inline 
+ unsigned long __fgl_cmpxchg(volatile void *ptr, unsigned long old,            
+                         unsigned long new, int size)                      
diff --git a/pkgs/os-specific/linux/ati-drivers/default.nix b/pkgs/os-specific/linux/ati-drivers/default.nix
index bb0888855095..404678426692 100644
--- a/pkgs/os-specific/linux/ati-drivers/default.nix
+++ b/pkgs/os-specific/linux/ati-drivers/default.nix
@@ -12,6 +12,12 @@
 
 assert (!libsOnly) -> kernel != null;
 
+# ------------ DROPPED SUPPORT FOR RADEONS HD 5 6 k --------------
+# Please note that the radeon-crimson-15.12-15 SADLY :(
+# drops support for pre-GCN cards so mainly
+# Radeons of series 5000 and 6000
+# ----------------------------------------------------------------
+
 # If you want to use a different Xorg version probably
 # DIR_DEPENDING_ON_XORG_VERSION in builder.sh has to be adopted (?)
 # make sure libglx.so of ati is used. xorg.xorgserver does provide it as well
@@ -25,13 +31,14 @@ assert (!libsOnly) -> kernel != null;
 
 # http://wiki.cchtml.com/index.php/Main_Page
 
-# There is one issue left:
+# 
 # /usr/lib/dri/fglrx_dri.so must point to /run/opengl-driver/lib/fglrx_dri.so
+# This is done in the builder script.
 
 with stdenv.lib;
 
 stdenv.mkDerivation {
-  name = "ati-drivers-15.7" + (optionalString (!libsOnly) "-${kernel.version}");
+  name = "ati-drivers-15.12" + (optionalString (!libsOnly) "-${kernel.version}");
 
   builder = ./builder.sh;
 
@@ -39,13 +46,22 @@ stdenv.mkDerivation {
   gcc = stdenv.cc.cc;
 
   src = fetchurl {
-    url = "http://www2.ati.com/drivers/linux/amd-driver-installer-15.20.1046-x86.x86_64.zip";
-    sha256 = "ffde64203f49d9288eaa25f4d744187b6f4f14a87a444bab6a001d822b327a9d";
+    url = "http://www2.ati.com/drivers/linux/radeon-crimson-15.12-15.302-151217a-297685e.zip";
+    sha256 = "704f2dfc14681f76dae3b4120c87b1ded33cf43d5a1d800b6de5ca292bb61e58";
     curlOpts = "--referer http://support.amd.com/en-us/download/desktop?os=Linux%20x86_64";
   };
 
-  patchPhase = "patch -p1 < ${./kernel-api-fixes.patch}";
   patchPhaseSamples = "patch -p2 < ${./patch-samples.patch}";
+# The following patches were found at https://aur.archlinux.org/packages/catalyst
+# they provide various fixes and allow catalyst crimson to build past kernel 4.2 to 4.3 at the very least.
+  patchPhase1 = "patch -p1 < ${./makefile_compat.patch}";
+  patchPhase2 = "patch -p1 < ${./lano1106_kcl_agp_13_4.patch}";
+  patchPhase3 = "patch -p1 < ${./lano1106_fglrx_intel_iommu.patch}";
+  patchPhase4 = "patch -p1 < ${./grsec_arch.patch}";
+  patchPhase5 = "patch -p1 < ${./fglrx_gpl_symbol.patch}";
+  patchPhase6 = "patch -p1 < ${./crimson_i686_xg.patch}";
+  patchPhase7 = "patch -p1 < ${./4.3-kolasa-seq_printf.patch}";
+  patchPhase8 = "patch -p1 < ${./4.3-gentoo-mtrr.patch}";
 
   buildInputs =
     [ xorg.libXext xorg.libX11 xorg.libXinerama
@@ -68,12 +84,13 @@ stdenv.mkDerivation {
       "${xorg.libXext}/lib"
       "${xorg.libX11}/lib"
       "${xorg.libXinerama}/lib"
+#      "${stdenv.cc.cc}/lib"
     ];
 
   # without this some applications like blender don't start, but they start
   # with nvidia. This causes them to be symlinked to $out/lib so that they
   # appear in /run/opengl-driver/lib which get's added to LD_LIBRARY_PATH
-  extraDRIlibs = [ xorg.libXext ];
+  extraDRIlibs = [ xorg.libXext xorg.libX11 ];
 
   inherit mesa qt4; # only required to build examples and amdcccle
 
diff --git a/pkgs/os-specific/linux/ati-drivers/fglrx_gpl_symbol.patch b/pkgs/os-specific/linux/ati-drivers/fglrx_gpl_symbol.patch
new file mode 100644
index 000000000000..2030b9eadd57
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/fglrx_gpl_symbol.patch
@@ -0,0 +1,11 @@
+--- 13.1/common/lib/modules/fglrx/build_mod/firegl_public.c	2013-01-15 22:33:27.000000000 +0100
++++ 13.1/common/lib/modules/fglrx/build_mod/firegl_public.c	2014-08-18 20:05:44.327520475 +0200
+@@ -250,7 +250,7 @@
+ #endif
+ 
+ #ifdef MODULE_LICENSE
+-MODULE_LICENSE("Proprietary. (C) 2002 - ATI Technologies, Starnberg, GERMANY");
++MODULE_LICENSE("GPL\0Proprietary. (C) 2002 - ATI Technologies, Starnberg, GERMANY");
+ #endif
+ #ifdef MODULE_DEVICE_TABLE
+ MODULE_DEVICE_TABLE(pci, fglrx_pci_table);
diff --git a/pkgs/os-specific/linux/ati-drivers/grsec_arch.patch b/pkgs/os-specific/linux/ati-drivers/grsec_arch.patch
new file mode 100644
index 000000000000..152e3a6bd365
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/grsec_arch.patch
@@ -0,0 +1,70 @@
+diff -uNr 15.12/common/lib/modules/fglrx//build_mod/firegl_public.c 15.12b/common/lib/modules/fglrx//build_mod/firegl_public.c
+--- 15.12/common/lib/modules/fglrx//build_mod/firegl_public.c	2015-12-13 15:12:03.000000000 +0100
++++ 15.12b/common/lib/modules/fglrx//build_mod/firegl_public.c	2015-12-13 19:40:34.991656996 +0100
+@@ -6468,9 +6468,14 @@
+       fpu_xsave(fpu);
+       if (!(fpu->state->xsave.xsave_hdr.xstate_bv & XSTATE_FP))
+ #else
++#ifdef CONFIG_GRKERNSEC
++        copy_xregs_to_kernel(&fpu->state->xsave);
++        if (!(fpu->state->xsave.header.xfeatures & XSTATE_FP))
++#else
+ 	  copy_xregs_to_kernel(&fpu->state.xsave);
+       if (!(fpu->state.xsave.header.xfeatures & XSTATE_FP))
+ #endif
++#endif
+          return 1;
+    } else if (static_cpu_has(X86_FEATURE_FXSR)) {
+ #if LINUX_VERSION_CODE < KERNEL_VERSION(4,2,0)
+@@ -6483,8 +6488,12 @@
+ #if LINUX_VERSION_CODE < KERNEL_VERSION(4,2,0)
+                   : [fx] "=m" (fpu->state->fsave));
+ #else
++#ifdef CONFIG_GRKERNSEC
++                  : [fx] "=m" (fpu->state->fsave));
++#else
+                   : [fx] "=m" (fpu->state.fsave));
+ #endif
++#endif
+         return 0;
+    }
+ 
+diff -uNr 15.12/common/lib/modules/fglrx//build_mod/kcl_acpi.c 15.12b/common/lib/modules/fglrx//build_mod/kcl_acpi.c
+--- 15.12/common/lib/modules/fglrx//build_mod/kcl_acpi.c	2015-12-13 15:12:03.000000000 +0100
++++ 15.12b/common/lib/modules/fglrx//build_mod/kcl_acpi.c	2015-12-13 19:44:36.774418592 +0100
+@@ -145,7 +145,11 @@
+     return NOTIFY_OK;
+ }
+ 
++#ifdef CONFIG_GRKERNSEC
++static notifier_block_no_const firegl_acpi_lid_notifier = {
++#else
+ static struct notifier_block firegl_acpi_lid_notifier = {
++#endif
+         .notifier_call = firegl_acpi_lid_event,
+ };
+ #endif
+@@ -400,7 +404,11 @@
+             KCL_DEBUG_ERROR ("Could not allocate enough memory for video notifier_block\n");
+             return -ENOMEM;
+         }
++#ifdef CONFIG_GRKERNSEC
++        ((notifier_block_no_const*)(*nb))->notifier_call = firegl_acpi_video_event;
++#else
+         ((struct notifier_block*)(*nb))->notifier_call = firegl_acpi_video_event;
++#endif
+         return register_acpi_notifier((struct notifier_block*)(*nb));
+     }
+ 
+@@ -413,7 +421,11 @@
+             KCL_DEBUG_ERROR ("Could not allocate enough memory for ac notifier_block\n");
+             return -ENOMEM;
+         }
++#ifdef CONFIG_GRKERNSEC
++        ((notifier_block_no_const*)(*nb))->notifier_call = firegl_acpi_ac_event;
++#else
+         ((struct notifier_block*)(*nb))->notifier_call = firegl_acpi_ac_event;
++#endif
+         return register_acpi_notifier((struct notifier_block*)(*nb));
+     }
+ 
diff --git a/pkgs/os-specific/linux/ati-drivers/kernel-api-fixes.patch b/pkgs/os-specific/linux/ati-drivers/kernel-api-fixes.patch
deleted file mode 100644
index f763518b249c..000000000000
--- a/pkgs/os-specific/linux/ati-drivers/kernel-api-fixes.patch
+++ /dev/null
@@ -1,99 +0,0 @@
-diff -Nru 15.7/common/lib/modules/fglrx/build_mod/firegl_public.c 15.7.new/common/lib/modules/fglrx/build_mod/firegl_public.c
---- 15.7/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-07-04 10:31:23.000000000 -0400
-+++ 15.7.new/common/lib/modules/fglrx/build_mod/firegl_public.c	2015-08-03 21:21:13.893211082 -0400
-@@ -242,6 +242,14 @@
- #endif
- 
- // ============================================================
-+
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(3,18,0)
-+#define __read_cr4 read_cr4
-+#define __write_cr4 write_cr4
-+#endif
-+
-+// ============================================================
-+
- /* globals */
- 
- char* firegl = NULL;
-@@ -3495,10 +3503,12 @@
-         KCL_PUB_InterruptHandlerWrap,
- #if LINUX_VERSION_CODE < KERNEL_VERSION(2,6,22)
-         ((useMSI) ? (SA_INTERRUPT) : (SA_SHIRQ)),
--#else
-+#elif LINUX_VERSION_CODE < KERNEL_VERSION(4,1,0)
-         //when MSI enabled. keep irq disabled when calling the action handler,
-         //exclude this IRQ from irq balancing (only on one CPU) 
-         ((useMSI) ? (IRQF_DISABLED) : (IRQF_SHARED)),    
-+#else
-+        ((useMSI) ? 0 : IRQF_SHARED),
- #endif
-         dev_name,
-         context);
-@@ -4498,8 +4508,8 @@
- 
-     if (cpu_has_pge)
-     {
--        cr4 = read_cr4();
--        write_cr4(cr4 & ~X86_CR4_PGE);
-+        cr4 = __read_cr4();
-+        __write_cr4(cr4 & ~X86_CR4_PGE);
-     }
-      __flush_tlb();
- 
-@@ -4512,7 +4522,7 @@
-     write_cr0(cr0 & 0xbfffffff);
-     if (cpu_has_pge)
-     {
--        write_cr4(cr4);
-+        __write_cr4(cr4);
-     }
-     local_irq_restore(flags);
- 
-@@ -4539,8 +4549,8 @@
- 
-     if (cpu_has_pge)
-     {
--        cr4 = read_cr4();
--        write_cr4(cr4 & ~X86_CR4_PGE);
-+        cr4 = __read_cr4();
-+        __write_cr4(cr4 & ~X86_CR4_PGE);
-     }
-      __flush_tlb();
-   
-@@ -4552,7 +4562,7 @@
-     write_cr0(cr0 & 0xbfffffff);
-     if (cpu_has_pge)
-     {
--        write_cr4(cr4);
-+        __write_cr4(cr4);
-     }
-     local_irq_restore(flags);
- 
-diff -Nru 15.7/common/lib/modules/fglrx/build_mod/kcl_acpi.c 15.7.new/common/lib/modules/fglrx/build_mod/kcl_acpi.c
---- 15.7/common/lib/modules/fglrx/build_mod/kcl_acpi.c	2015-07-04 10:31:23.000000000 -0400
-+++ 15.7.new/common/lib/modules/fglrx/build_mod/kcl_acpi.c	2015-08-02 19:59:54.797911610 -0400
-@@ -861,7 +861,10 @@
- #elif LINUX_VERSION_CODE >= KERNEL_VERSION(3,17,0)
-     if(pdev)
-     {
--       pci_ignore_hotplug(pdev);
-+      struct pci_dev *bridge = pdev->bus->self;
-+
-+      pdev->ignore_hotplug = 1;
-+      if(bridge) bridge->ignore_hotplug = 1; 
-     }
- #endif
- }
-diff -Nru 15.7/common/lib/modules/fglrx/build_mod/kcl_str.c 15.7.new/common/lib/modules/fglrx/build_mod/kcl_str.c
---- 15.7/common/lib/modules/fglrx/build_mod/kcl_str.c	2015-07-04 10:31:23.000000000 -0400
-+++ 15.7.new/common/lib/modules/fglrx/build_mod/kcl_str.c	2015-08-03 00:35:25.938410435 -0400
-@@ -169,7 +169,7 @@
-                                   const char* s2,
-                                   KCL_TYPE_SizeSigned count)
- {
--    return strnicmp(s1, s2, count);
-+    return strncasecmp(s1, s2, count);
- }
- 
- /** \brief Locate character in string
diff --git a/pkgs/os-specific/linux/ati-drivers/lano1106_fglrx_intel_iommu.patch b/pkgs/os-specific/linux/ati-drivers/lano1106_fglrx_intel_iommu.patch
new file mode 100644
index 000000000000..101654c41c68
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/lano1106_fglrx_intel_iommu.patch
@@ -0,0 +1,11 @@
+--- 13.4/common/lib/modules/fglrx/build_mod/firegl_public.c	2013-04-16 23:29:55.000000000 +0200
++++ 13.4/common/lib/modules/fglrx/build_mod/firegl_public.c	2013-05-21 17:05:34.726681102 +0200
+@@ -93,7 +93,7 @@
+    and they use different config options. These options can only be enabled
+    on x86_64 with newer 2.6 kernels (2.6.23 for intel, 2.6.26 for amd).
+ */
+-#if defined(CONFIG_AMD_IOMMU) || defined(CONFIG_DMAR)
++#if defined(CONFIG_AMD_IOMMU) || defined(CONFIG_INTEL_IOMMU)
+     #define FIREGL_DMA_REMAPPING
+ #endif
+
diff --git a/pkgs/os-specific/linux/ati-drivers/lano1106_kcl_agp_13_4.patch b/pkgs/os-specific/linux/ati-drivers/lano1106_kcl_agp_13_4.patch
new file mode 100644
index 000000000000..d39c5aaeb108
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/lano1106_kcl_agp_13_4.patch
@@ -0,0 +1,90 @@
+--- 13.4/common/lib/modules/fglrx/build_mod/kcl_agp.c	2013-05-24 16:45:52.236740084 -0400
++++ 13.4/common/lib/modules/fglrx/build_mod/kcl_agp.c	2013-05-24 16:49:29.283579408 -0400
+@@ -56,6 +56,43 @@ unsigned int KCL_AGP_IsInUse(void)
+     return kcl_agp_is_in_use;
+ }
+
++/** \brief Find AGP caps registers in PCI config space
++ ** \param dev PCI device handle
++ ** \return Positive register index on success, negative errno on error
++ */
++int ATI_API_CALL KCL_AGP_FindCapsRegisters(KCL_PCI_DevHandle dev)
++{
++    u8 capndx;
++    u32 cap_id;
++
++    if (!dev)
++    {
++        return -ENODEV;
++    }
++
++    pci_read_config_byte((struct pci_dev*)dev, 0x34, &capndx);
++
++    if (capndx == 0x00)
++    {
++        return -ENODATA;
++    }
++
++    do
++    { // search capability list for AGP caps
++        pci_read_config_dword((struct pci_dev*)dev, capndx, &cap_id);
++
++        if ((cap_id & 0xff) == 0x02)
++        {
++            return capndx;
++        }
++
++        capndx = (cap_id >> 8) & 0xff;
++    }
++    while (capndx != 0x00);
++
++    return -ENODATA;
++}
++
+ #if defined(CONFIG_AGP) || defined(CONFIG_AGP_MODULE)
+
+ typedef struct {
+@@ -272,43 +309,6 @@ int ATI_API_CALL KCL_AGP_Enable(unsigned
+     }
+ }
+
+-/** \brief Find AGP caps registers in PCI config space
+- ** \param dev PCI device handle
+- ** \return Positive register index on success, negative errno on error
+- */
+-int ATI_API_CALL KCL_AGP_FindCapsRegisters(KCL_PCI_DevHandle dev)
+-{
+-    u8 capndx;
+-    u32 cap_id;
+-
+-    if (!dev)
+-    {
+-        return -ENODEV;
+-    }
+-
+-    pci_read_config_byte((struct pci_dev*)dev, 0x34, &capndx);
+-
+-    if (capndx == 0x00)
+-    {
+-        return -ENODATA;
+-    }
+-
+-    do
+-    { // search capability list for AGP caps
+-        pci_read_config_dword((struct pci_dev*)dev, capndx, &cap_id);
+-
+-        if ((cap_id & 0xff) == 0x02)
+-        {
+-            return capndx;
+-        }
+-
+-        capndx = (cap_id >> 8) & 0xff;
+-    }
+-    while (capndx != 0x00);
+-
+-    return -ENODATA;
+-}
+-
+ /** \brief Get AGP caps
+  ** \param dev PCI device handle
+  ** \param caps pointer to caps vector
diff --git a/pkgs/os-specific/linux/ati-drivers/makefile_compat.patch b/pkgs/os-specific/linux/ati-drivers/makefile_compat.patch
new file mode 100644
index 000000000000..defa3d8d8d5e
--- /dev/null
+++ b/pkgs/os-specific/linux/ati-drivers/makefile_compat.patch
@@ -0,0 +1,10 @@
+--- 10.10/common/lib/modules/fglrx/build_mod/2.6.x/Makefile	2010-09-22 09:15:33.000000000 +0200
++++ 10.10/common/lib/modules/fglrx/build_mod/2.6.x/Makefile	2010-10-01 17:57:21.057820899 +0200
+@@ -66,6 +66,7 @@
+                 -DFGL_GART_RESERVED_SLOT \
+                 -DFGL_LINUX253P1_VMA_API \
+                 -DPAGE_ATTR_FIX=$(PAGE_ATTR_FIX) \
++                -DCOMPAT_ALLOC_USER_SPACE=$(COMPAT_ALLOC_USER_SPACE) \
+ 
+ ifeq ($(KERNELRELEASE),)
+ # on first call from remote location we get into this path
