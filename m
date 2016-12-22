From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: 0.6.5.8 -> 0.7.0-rc2
Date: Thu, 22 Dec 2016 14:23:24 +0000
Message-ID: <21359.patch.1fdc31db2e0b@nixpkgs.nixlore.dev>
In-Reply-To: <21359@nixpkgs.nixlore.dev>
References: <21359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21359/commits/1fdc31db2e0bde7cf85a95e72430ef3b15a64f03
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/spl/default.nix     |  4 +--
 pkgs/os-specific/linux/zfs/default.nix     | 16 ++++++++---
 pkgs/os-specific/linux/zfs/nix-build.patch | 32 +++++++++++-----------
 3 files changed, 30 insertions(+), 22 deletions(-)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index e84c964d675f..9621b42b58d7 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -17,13 +17,13 @@ assert buildKernel -> kernel != null;
 stdenv.mkDerivation rec {
   name = "spl-${configFile}-${version}${optionalString buildKernel "-${kernel.version}"}";
 
-  version = "0.6.5.8";
+  version = "0.7.0-rc2";
 
   src = fetchFromGitHub {
     owner = "zfsonlinux";
     repo = "spl";
     rev = "spl-${version}";
-    sha256 = "000yvaccqlkrq15sdz0734fp3lkmx58182cdcfpm4869i0q7rf0s";
+    sha256 = "1y7jlyj8jwgrgnd6hiabms5h9430b6wjbnr3pwb16mv40wns1i65";
   };
 
   patches = [ ./const.patch ./install_prefix.patch ];
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index d7e406107b1b..5f060b7792fe 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchFromGitHub, autoreconfHook, utillinux, nukeReferences, coreutils
+, attr, fetchpatch
 , configFile ? "all"
 
 # Userspace dependencies
@@ -20,20 +21,27 @@ assert buildKernel -> kernel != null && spl != null;
 stdenv.mkDerivation rec {
   name = "zfs-${configFile}-${version}${optionalString buildKernel "-${kernel.version}"}";
 
-  version = "0.6.5.8";
+  version = "0.7.0-rc2";
 
   src = fetchFromGitHub {
     owner = "zfsonlinux";
     repo = "zfs";
     rev = "zfs-${version}";
-    sha256 = "0qccz1832p3i80qlrrrypypspb9sy9hmpgcfx9vmhnqmkf0yri4a";
+    sha256 = "197y2jyav9h1ksri9kzqvrwmzpb58mlgw27vfvgd4bvxpwfxq53s";
   };
 
-  patches = [ ./nix-build.patch ];
+  patches = [
+    ./nix-build.patch
+    (fetchpatch {
+        name = "Kernel_4.9_zfs_aio_fsync_removal.patch";
+        url = "https://github.com/zfsonlinux/zfs/commit/99ca173929cb693012dabe98bcee4f12ec7e6e92.patch";
+        sha256 = "10npvpj52rpq88vdsn7zkdhx2lphzvqypsd9abdadjbqkwxld9la";
+    })
+  ];
 
   buildInputs = [ autoreconfHook nukeReferences ]
     ++ optionals buildKernel [ spl ]
-    ++ optionals buildUser [ zlib libuuid python ];
+    ++ optionals buildUser [ attr zlib libuuid python ];
 
   # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
   NIX_CFLAGS_LINK = "-lgcc_s";
diff --git a/pkgs/os-specific/linux/zfs/nix-build.patch b/pkgs/os-specific/linux/zfs/nix-build.patch
index cc9e36838c7e..7de3badab304 100644
--- a/pkgs/os-specific/linux/zfs/nix-build.patch
+++ b/pkgs/os-specific/linux/zfs/nix-build.patch
@@ -1,5 +1,5 @@
 diff --git a/Makefile.am b/Makefile.am
-index f8abb5f..82e8fb6 100644
+index e009212f4..27ff7c6e0 100644
 --- a/Makefile.am
 +++ b/Makefile.am
 @@ -11,10 +11,10 @@ endif
@@ -16,7 +16,7 @@ index f8abb5f..82e8fb6 100644
  endif
  
 diff --git a/include/Makefile.am b/include/Makefile.am
-index a94cad5..a160fe2 100644
+index a94cad50d..a160fe23e 100644
 --- a/include/Makefile.am
 +++ b/include/Makefile.am
 @@ -29,6 +29,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
@@ -28,10 +28,10 @@ index a94cad5..a160fe2 100644
  kernel_HEADERS = $(COMMON_H) $(KERNEL_H)
  endif
 diff --git a/include/linux/Makefile.am b/include/linux/Makefile.am
-index 595d1db..d41375d 100644
+index 9bb0b3493..885d1b0ca 100644
 --- a/include/linux/Makefile.am
 +++ b/include/linux/Makefile.am
-@@ -18,6 +18,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
+@@ -21,6 +21,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
  endif
  
  if CONFIG_KERNEL
@@ -40,10 +40,10 @@ index 595d1db..d41375d 100644
  kernel_HEADERS = $(COMMON_H) $(KERNEL_H)
  endif
 diff --git a/include/sys/Makefile.am b/include/sys/Makefile.am
-index 77ecfb2..52b3612 100644
+index 956643801..2cb8eb169 100644
 --- a/include/sys/Makefile.am
 +++ b/include/sys/Makefile.am
-@@ -114,6 +114,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
+@@ -129,6 +129,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
  endif
  
  if CONFIG_KERNEL
@@ -52,7 +52,7 @@ index 77ecfb2..52b3612 100644
  kernel_HEADERS = $(COMMON_H) $(KERNEL_H)
  endif
 diff --git a/include/sys/fm/Makefile.am b/include/sys/fm/Makefile.am
-index 8bca5d8..a5eafcd 100644
+index 8bca5d846..a5eafcd5e 100644
 --- a/include/sys/fm/Makefile.am
 +++ b/include/sys/fm/Makefile.am
 @@ -16,6 +16,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
@@ -64,7 +64,7 @@ index 8bca5d8..a5eafcd 100644
  kernel_HEADERS = $(COMMON_H) $(KERNEL_H)
  endif
 diff --git a/include/sys/fm/fs/Makefile.am b/include/sys/fm/fs/Makefile.am
-index fdc9eb5..807c47c 100644
+index fdc9eb545..807c47cd2 100644
 --- a/include/sys/fm/fs/Makefile.am
 +++ b/include/sys/fm/fs/Makefile.am
 @@ -13,6 +13,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
@@ -76,7 +76,7 @@ index fdc9eb5..807c47c 100644
  kernel_HEADERS = $(COMMON_H) $(KERNEL_H)
  endif
 diff --git a/include/sys/fs/Makefile.am b/include/sys/fs/Makefile.am
-index 0859b9f..b0c6eec 100644
+index 0859b9f67..b0c6eec8b 100644
 --- a/include/sys/fs/Makefile.am
 +++ b/include/sys/fs/Makefile.am
 @@ -13,6 +13,6 @@ libzfs_HEADERS = $(COMMON_H) $(USER_H)
@@ -88,10 +88,10 @@ index 0859b9f..b0c6eec 100644
  kernel_HEADERS = $(COMMON_H) $(KERNEL_H)
  endif
 diff --git a/module/Makefile.in b/module/Makefile.in
-index d4ddee2..876c811 100644
+index e4f06a6e8..8d02f57dd 100644
 --- a/module/Makefile.in
 +++ b/module/Makefile.in
-@@ -18,9 +18,9 @@ modules:
+@@ -21,9 +21,9 @@ modules:
  	@# installed devel headers, or they may be in the module
  	@# subdirectory when building against the spl source tree.
  	@if [ -f @SPL_OBJ@/@SPL_SYMBOLS@ ]; then \
@@ -103,16 +103,16 @@ index d4ddee2..876c811 100644
  	else \
  		echo -e "\n" \
  		"*** Missing spl symbols ensure you have built the spl:\n" \
-@@ -28,6 +28,8 @@ modules:
+@@ -31,6 +31,8 @@ modules:
  		"*** - @SPL_OBJ@/module/@SPL_SYMBOLS@\n"; \
  		exit 1; \
  	fi
 +	@# when copying a file out of the nix store, we need to make it writable again.
 +	chmod +w @SPL_SYMBOLS@
- 	$(MAKE) -C @LINUX_OBJ@ SUBDIRS=`pwd` @KERNELMAKE_PARAMS@ CONFIG_ZFS=m $@
- 
- clean:
-@@ -42,15 +44,15 @@ clean:
+ 	list='$(SUBDIR_TARGETS)'; for targetdir in $$list; do \
+ 		$(MAKE) -C $$targetdir; \
+ 	done
+@@ -48,15 +50,15 @@ clean:
  modules_install:
  	@# Install the kernel modules
  	$(MAKE) -C @LINUX_OBJ@ SUBDIRS=`pwd` $@ \
