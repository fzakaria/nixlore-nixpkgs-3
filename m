From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zfsUnstable: 0.8.1 -> 24-09-2019
Date: Wed, 25 Sep 2019 10:32:30 +0000
Message-ID: <69413.patch.0eb4df7fba3c@nixpkgs.nixlore.dev>
In-Reply-To: <69413@nixpkgs.nixlore.dev>
References: <69413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69413/commits/0eb4df7fba3c84cfdc4cfb62114a73ab8459b802
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ support kernels >= 5.3
---
 .../linux/zfs/build-fixes-stable.patch        | 36 +++++++++++++++++++
 .../linux/zfs/build-fixes-unstable.patch      | 18 ++++++----
 pkgs/os-specific/linux/zfs/default.nix        | 26 +++++++++-----
 3 files changed, 65 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zfs/build-fixes-stable.patch

diff --git a/pkgs/os-specific/linux/zfs/build-fixes-stable.patch b/pkgs/os-specific/linux/zfs/build-fixes-stable.patch
new file mode 100644
index 000000000000..ff2c6e2e1503
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/build-fixes-stable.patch
@@ -0,0 +1,36 @@
+From b323e7a7ebb2327943851fa3fd139399eb24d3dd Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Mon, 13 Aug 2018 22:58:21 +0200
+Subject: [PATCH] build fixes needed for nixos
+
+---
+ module/Makefile.in | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/module/Makefile.in b/module/Makefile.in
+index 935bd2663..afb08df81 100644
+--- a/module/Makefile.in
++++ b/module/Makefile.in
+@@ -44,15 +44,15 @@ clean:
+ modules_install:
+ 	@# Install the kernel modules
+ 	$(MAKE) -C @LINUX_OBJ@ M=`pwd` $@ \
+-		INSTALL_MOD_PATH=$(DESTDIR)$(INSTALL_MOD_PATH) \
++		INSTALL_MOD_PATH=@prefix@/$(INSTALL_MOD_PATH) \
+ 		INSTALL_MOD_DIR=$(INSTALL_MOD_DIR) \
+ 		KERNELRELEASE=@LINUX_VERSION@
+ 	@# Remove extraneous build products when packaging
+-	kmoddir=$(DESTDIR)$(INSTALL_MOD_PATH)/lib/modules/@LINUX_VERSION@; \
+-	if [ -n "$(DESTDIR)" ]; then \
++	kmoddir=@prefix@$(INSTALL_MOD_PATH)/lib/modules/@LINUX_VERSION@; \
++	if [ -n "@prefix@" ]; then \
+ 		find $$kmoddir -name 'modules.*' | xargs $(RM); \
+ 	fi
+-	sysmap=$(DESTDIR)$(INSTALL_MOD_PATH)/boot/System.map-@LINUX_VERSION@; \
++	sysmap=@prefix@$(INSTALL_MOD_PATH)/boot/System.map-@LINUX_VERSION@; \
+ 	if [ -f $$sysmap ]; then \
+ 		depmod -ae -F $$sysmap @LINUX_VERSION@; \
+ 	fi
+-- 
+2.19.2
+
diff --git a/pkgs/os-specific/linux/zfs/build-fixes-unstable.patch b/pkgs/os-specific/linux/zfs/build-fixes-unstable.patch
index ff2c6e2e1503..906808a10656 100644
--- a/pkgs/os-specific/linux/zfs/build-fixes-unstable.patch
+++ b/pkgs/os-specific/linux/zfs/build-fixes-unstable.patch
@@ -1,20 +1,24 @@
-From b323e7a7ebb2327943851fa3fd139399eb24d3dd Mon Sep 17 00:00:00 2001
+From 479b3aa27aa1307008febd8d0cf86292145cb3d3 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Mon, 13 Aug 2018 22:58:21 +0200
+Date: Wed, 25 Sep 2019 10:17:14 +0100
 Subject: [PATCH] build fixes needed for nixos
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
 
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
 ---
  module/Makefile.in | 8 ++++----
  1 file changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/module/Makefile.in b/module/Makefile.in
-index 935bd2663..afb08df81 100644
+index 194133864..dac1301b5 100644
 --- a/module/Makefile.in
 +++ b/module/Makefile.in
-@@ -44,15 +44,15 @@ clean:
- modules_install:
+@@ -60,15 +60,15 @@ clean: clean-@ac_system@
+ modules_install-Linux:
  	@# Install the kernel modules
- 	$(MAKE) -C @LINUX_OBJ@ M=`pwd` $@ \
+ 	$(MAKE) -C @LINUX_OBJ@ M=`pwd` modules_install \
 -		INSTALL_MOD_PATH=$(DESTDIR)$(INSTALL_MOD_PATH) \
 +		INSTALL_MOD_PATH=@prefix@/$(INSTALL_MOD_PATH) \
  		INSTALL_MOD_DIR=$(INSTALL_MOD_DIR) \
@@ -32,5 +36,5 @@ index 935bd2663..afb08df81 100644
  		depmod -ae -F $$sysmap @LINUX_VERSION@; \
  	fi
 -- 
-2.19.2
+2.22.1
 
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 1b9b5a3ba515..5a040e0e1b88 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, utillinux, nukeReferences, coreutils
+{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, utillinux, nukeReferences, coreutils
 , perl, buildPackages
 , configFile ? "all"
 
@@ -45,8 +45,9 @@ let
         patchShebangs scripts
         # The arrays must remain the same length, so we repeat a flag that is
         # already part of the command and therefore has no effect.
-        substituteInPlace ./module/zfs/zfs_ctldir.c --replace '"/usr/bin/env", "umount"' '"${utillinux}/bin/umount", "-n"' \
-                                                    --replace '"/usr/bin/env", "mount"'  '"${utillinux}/bin/mount", "-n"'
+        substituteInPlace ./module/${optionalString (isUnstable) "os/linux/"}zfs/zfs_ctldir.c \
+          --replace '"/usr/bin/env", "umount"' '"${utillinux}/bin/umount", "-n"' \
+          --replace '"/usr/bin/env", "mount"'  '"${utillinux}/bin/mount", "-n"'
       '' + optionalString buildUser ''
         substituteInPlace ./lib/libzfs/libzfs_mount.c --replace "/bin/umount"             "${utillinux}/bin/umount" \
                                                       --replace "/bin/mount"              "${utillinux}/bin/mount"
@@ -91,6 +92,7 @@ let
         "--sysconfdir=/etc"
         "--localstatedir=/var"
         "--enable-systemd"
+        "--disable-initramfs"
       ] ++ optionals buildKernel ([
         "--with-linux=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
         "--with-linux-obj=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
@@ -111,12 +113,12 @@ let
         echo "${utillinux}" >> "$out/nix-support/extra-refs"
       '' + optionalString buildUser ''
         # Remove provided services as they are buggy
-        rm $out/etc/systemd/system/zfs-import-*.service
+        rm $out/etc/systemd/system/zfs-import*.service
 
         sed -i '/zfs-import-scan.service/d' $out/etc/systemd/system/*
 
         for i in $out/etc/systemd/system/*; do
-        substituteInPlace $i --replace "zfs-import-cache.service" "zfs-import.target"
+          substituteInPlace $i --replace "zfs-import-cache.service" "zfs-import.target"
         done
 
         # Fix pkgconfig.
@@ -159,7 +161,7 @@ in {
     sha256 = "0wlbziijx08a9bmbyq4gfz4by9l5jrx44g18i99qnfm78k2q8a84";
 
     extraPatches = [
-      ./build-fixes-unstable.patch
+      ./build-fixes-stable.patch
     ];
   };
 
@@ -168,13 +170,21 @@ in {
     # incompatibleKernelVersion = "4.19";
 
     # this package should point to a version / git revision compatible with the latest kernel release
-    version = "0.8.1";
+    version = "24-09-2019";
+    rev = "d359e99c38f66732d42278c32d52cfcf1839aa4f";
 
-    sha256 = "0wlbziijx08a9bmbyq4gfz4by9l5jrx44g18i99qnfm78k2q8a84";
+    sha256 = "13jg1pd06bcx9nf1z4jmsasnbghvy825s52x78j7m9r4jd4i70fy";
     isUnstable = true;
 
     extraPatches = [
+      # you can use this branch to rebase this patch
+      # https://github.com/Mic92/zfs/commits/nixos-fixes
       ./build-fixes-unstable.patch
+      # https://github.com/zfsonlinux/zfs/pull/9361
+      (fetchpatch {
+        url = "https://github.com/zfsonlinux/zfs/commit/184d9ab2e65a94eb3eecbb7c303e8349ec40c4ea.patch";
+        sha256 = "03qn1ppmy8qg8n6msmh5cbpkzi8dwr3ij7iy3i2gs1cxrhykgk4m";
+      })
     ];
   };
 }
