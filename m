From: "highghlow" <highghlow@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] treewide: add support for Elbrus 2000 (e2k) architecture
Date: Sat, 05 Dec 2026 09:44:59 +0000
Message-ID: <597868.patch.900a2f55bb73@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/900a2f55bb7349a0dd4bcf1e94ce75ea0dfa384e
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094459.rtX8D-Cc3bQMNKKEHtAgpxKT9vESmr66mYBaHkIaB-8@z>

---
 lib/platforms/generate.nix                    |   1 +
 lib/platforms/generated.json                  |   7 +-
 lib/systems/architectures.nix                 |  15 +
 lib/systems/examples.nix                      |  16 +
 lib/systems/inspect.nix                       |   6 +
 lib/systems/parse.nix                         |   6 +
 .../bintools-wrapper/default.nix              |   2 +
 pkgs/build-support/cc-wrapper/default.nix     |  11 +
 pkgs/development/mcst/default.nix             |  38 ++
 ...l-usage-of-BASH-or-BASH-in-installed.patch | 133 ++++++
 pkgs/development/mcst/glibc/common.nix        | 265 +++++++++++
 .../mcst/glibc/darwin-cross-build.patch       |  77 ++++
 pkgs/development/mcst/glibc/default.nix       | 195 +++++++++
 .../glibc/dont-use-system-ld-so-cache.patch   |  64 +++
 .../glibc/dont-use-system-ld-so-preload.patch |  12 +
 .../glibc/fix-rpc-types-musl-conflicts.patch  |  38 ++
 .../mcst/glibc/fix-unwinding.patch            |  64 +++
 .../glibc/fix_path_attribute_in_getconf.patch |   6 +
 pkgs/development/mcst/glibc/info.nix          |  30 ++
 .../development/mcst/glibc/locales-builder.sh |  18 +
 pkgs/development/mcst/glibc/locales.nix       |  83 ++++
 pkgs/development/mcst/glibc/mtrace.nix        |  40 ++
 pkgs/development/mcst/glibc/multi.nix         |  38 ++
 .../mcst/glibc/nix-locale-archive.patch       | 121 ++++++
 .../mcst/glibc/nix-nss-open-files.patch       |  51 +++
 pkgs/development/mcst/glibc/rpcgen-path.patch |  54 +++
 pkgs/development/mcst/lcc/default.nix         | 411 ++++++++++++++++++
 .../mcst/lcc/lcc-libs-add-cpp.patch           |  12 +
 pkgs/development/mcst/linux/default.nix       |  26 ++
 pkgs/stdenv/cross/default.nix                 |   2 +
 pkgs/top-level/all-packages.nix               |   2 +
 31 files changed, 1843 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/mcst/default.nix
 create mode 100644 pkgs/development/mcst/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
 create mode 100644 pkgs/development/mcst/glibc/common.nix
 create mode 100644 pkgs/development/mcst/glibc/darwin-cross-build.patch
 create mode 100644 pkgs/development/mcst/glibc/default.nix
 create mode 100644 pkgs/development/mcst/glibc/dont-use-system-ld-so-cache.patch
 create mode 100644 pkgs/development/mcst/glibc/dont-use-system-ld-so-preload.patch
 create mode 100644 pkgs/development/mcst/glibc/fix-rpc-types-musl-conflicts.patch
 create mode 100644 pkgs/development/mcst/glibc/fix-unwinding.patch
 create mode 100644 pkgs/development/mcst/glibc/fix_path_attribute_in_getconf.patch
 create mode 100644 pkgs/development/mcst/glibc/info.nix
 create mode 100644 pkgs/development/mcst/glibc/locales-builder.sh
 create mode 100644 pkgs/development/mcst/glibc/locales.nix
 create mode 100644 pkgs/development/mcst/glibc/mtrace.nix
 create mode 100644 pkgs/development/mcst/glibc/multi.nix
 create mode 100644 pkgs/development/mcst/glibc/nix-locale-archive.patch
 create mode 100644 pkgs/development/mcst/glibc/nix-nss-open-files.patch
 create mode 100644 pkgs/development/mcst/glibc/rpcgen-path.patch
 create mode 100644 pkgs/development/mcst/lcc/default.nix
 create mode 100644 pkgs/development/mcst/lcc/lcc-libs-add-cpp.patch
 create mode 100644 pkgs/development/mcst/linux/default.nix

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index edc87b930932..ed6cf342b6b3 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -63,6 +63,7 @@ let
     "riscv64-linux"
     "s390-linux"
     "s390x-linux"
+    "e2k-linux"
 
     # MMIXware
     "mmix-mmixware"
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
index 2e03f75c1f35..02e1e327fd69 100644
--- a/lib/platforms/generated.json
+++ b/lib/platforms/generated.json
@@ -66,6 +66,7 @@
     "riscv64-linux",
     "s390-linux",
     "s390x-linux",
+    "e2k-linux",
     "mmix-mmixware",
     "aarch64-netbsd",
     "armv6l-netbsd",
@@ -214,6 +215,7 @@
     "riscv64-linux",
     "s390-linux",
     "s390x-linux",
+    "e2k-linux",
     "armv5tel-linux",
     "armv6l-linux",
     "armv7a-linux",
@@ -260,7 +262,8 @@
     "riscv32-linux",
     "riscv64-linux",
     "s390-linux",
-    "s390x-linux"
+    "s390x-linux",
+    "e2k-linux"
   ],
   "littleEndian": [
     "x86_64-linux",
@@ -290,6 +293,7 @@
     "powerpc64le-linux",
     "riscv32-linux",
     "riscv64-linux",
+    "e2k-linux",
     "aarch64-netbsd",
     "armv6l-netbsd",
     "armv7a-netbsd",
@@ -450,6 +454,7 @@
     "riscv64-linux",
     "s390-linux",
     "s390x-linux",
+    "e2k-linux",
     "aarch64-netbsd",
     "armv6l-netbsd",
     "armv7a-netbsd",
diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index 166b55f7d7d1..12c0b63c335e 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -373,6 +373,13 @@ rec {
       "lamcas"
       "ld-seq-sa"
     ];
+    # Elbrus 2000
+    e2k = [ ];
+    elbrus-v2 = [ ];
+    elbrus-v3 = [ ];
+    elbrus-v4 = [ ];
+    elbrus-v5 = [ ];
+    elbrus-v6 = [ ];
     # other
     armv5te = [ ];
     armv6 = [ ];
@@ -544,6 +551,14 @@ rec {
         "la64v1.1"
       ];
 
+      # Elbrus 2000
+      e2k = [ ];
+      elbrus-v2 = [ "e2k" ];
+      elbrus-v3 = [ "elbrus-v2" ] ++ inferiors.elbrus-v2;
+      elbrus-v4 = [ "elbrus-v3" ] ++ inferiors.elbrus-v3;
+      elbrus-v5 = [ "elbrus-v4" ] ++ inferiors.elbrus-v4;
+      elbrus-v6 = [ "elbrus-v5" ] ++ inferiors.elbrus-v5;
+
       # other
       armv5te = [ ];
       armv6 = [ ];
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 1e6b56c90211..82d202c31f1e 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -241,6 +241,22 @@ rec {
     config = "s390x-unknown-linux-gnu";
   };
 
+  e2k = {
+    config = "e2k-unknown-linux-gnu";
+  };
+  e2kv3 = e2k // {
+    gcc.arch = "elbrus-v3";
+  };
+  e2kv4 = e2k // {
+    gcc.arch = "elbrus-v4";
+  };
+  e2kv5 = e2k // {
+    gcc.arch = "elbrus-v5";
+  };
+  e2kv6 = e2k // {
+    gcc.arch = "elbrus-v6";
+  };
+
   arm-embedded = {
     config = "arm-none-eabi";
   };
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 9455828b2f9f..687c7d123818 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -285,6 +285,12 @@ rec {
         bits = 64;
       };
     };
+    isElbrus = {
+      cpu = {
+        family = "e2k";
+        bits = 64;
+      };
+    };
     isLoongArch64 = {
       cpu = {
         family = "loongarch";
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 39539142cb8c..8de6cd040f6c 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -397,6 +397,12 @@ rec {
         family = "arc";
       };
 
+      e2k = {
+        bits = 64;
+        significantByte = littleEndian;
+        family = "e2k";
+      };
+
       loongarch64 = {
         bits = 64;
         significantByte = littleEndian;
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..7c77fff46da4 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -151,6 +151,8 @@ let
       "${sharedLibraryLoader}/lib/ld-linux-riscv*.so.1"
     else if targetPlatform.isLoongArch64 then
       "${sharedLibraryLoader}/lib/ld-linux-loongarch*.so.1"
+    else if targetPlatform.isElbrus then
+      "${sharedLibraryLoader}/lib/ld-linux.so.2"
     else if targetPlatform.isDarwin then
       "/usr/lib/dyld"
     else if targetPlatform.isFreeBSD then
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 159054a0e3c4..8126c8d232ce 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -573,6 +573,11 @@ stdenvNoCC.mkDerivation {
       wrap ${targetPrefix}arocc $wrapper $ccPath/arocc${exeSuffix}
       ln -s ${targetPrefix}arocc $out/bin/${targetPrefix}cc
       export named_cc=${targetPrefix}arocc
+    elif [ -e $ccPath/lcc${exeSuffix} ]; then
+      wrap ${targetPrefix}lcc $wrapper $ccPath/lcc${exeSuffix}
+      ln -s ${targetPrefix}lcc $out/bin/${targetPrefix}cc
+      export named_cc=${targetPrefix}lcc
+      export named_cxx=${targetPrefix}l++
     fi
 
     if [ -e $ccPath/${targetPrefix}g++${exeSuffix} ]; then
@@ -581,6 +586,9 @@ stdenvNoCC.mkDerivation {
     elif [ -e $ccPath/clang++${exeSuffix} ]; then
       wrap ${targetPrefix}clang++ $wrapper $ccPath/clang++${exeSuffix}
       ln -s ${targetPrefix}clang++ $out/bin/${targetPrefix}c++
+    elif [ -e $ccPath/l++${exeSuffix} ]; then
+      wrap ${targetPrefix}l++ $wrapper $ccPath/l++${exeSuffix}
+      ln -s ${targetPrefix}l++ $out/bin/${targetPrefix}c++
     fi
 
     if [ -e $ccPath/${targetPrefix}cpp${exeSuffix} ]; then
@@ -618,6 +626,9 @@ stdenvNoCC.mkDerivation {
     elif [ -e $ccPath/flang ]; then
       wrap ${targetPrefix}flang $wrapper $ccPath/flang
       export named_fc=${targetPrefix}flang
+    elif [ -e $ccPath/lfortran ]; then
+      wrap ${targetPrefix}lfortran $wrapper $ccPath/lfortran
+      export named_fc=${targetPrefix}lfortran
     fi
   ''
 
diff --git a/pkgs/development/mcst/default.nix b/pkgs/development/mcst/default.nix
new file mode 100644
index 000000000000..c77f2da9f396
--- /dev/null
+++ b/pkgs/development/mcst/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  pkgs,
+}:
+
+lib.makeScope pkgs.newScope (
+  self:
+  let
+    inherit (self) callPackage;
+
+    bootstrapStdenv = pkgs.stdenv.override (prev: {
+      cc = pkgs.mcst.lcc-bootstrap;
+      hostPlatform = prev.targetPlatform;
+      allowedRequisites = null;
+    });
+
+    glibc = callPackage ./glibc {
+      stdenv = bootstrapStdenv;
+    };
+    linuxPackages = callPackage ./linux { };
+    lccPackages = callPackage ./lcc { };
+  in
+  {
+    inherit glibc;
+    inherit (linuxPackages) linux linux-headers;
+    inherit (lccPackages)
+      lcc-base
+      bintools-unwrapped
+      lcc-libs-bin
+      bintools-bootstrap
+      lcc-bootstrap
+      lcc-libs
+      lcc-unwrapped
+      bintools
+      lcc
+      ;
+  }
+)
diff --git a/pkgs/development/mcst/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/mcst/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
new file mode 100644
index 000000000000..b2c998aabbef
--- /dev/null
+++ b/pkgs/development/mcst/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
@@ -0,0 +1,133 @@
+From faeeb0f353f5540da2015a41cb60fe43d199a1ac Mon Sep 17 00:00:00 2001
+From: Bernardo Meurer <bernardo@meurer.org>
+Date: Fri, 22 Jul 2022 22:11:07 -0700
+Subject: [PATCH] Revert "Remove all usage of @BASH@ or ${BASH} in installed
+ files, and hardcode /bin/bash instead"
+
+We need the ability to override to use `/bin/sh` here to avoid having
+some bootstrap tools in a final build product.
+
+This reverts commit 5188a9d0265cc6f7235a8af1d31ab02e4a24853d.
+
+Co-authored-by: Maximilian Bosch <maximilian@mbosch.me>
+---
+ debug/Makefile     | 5 +++--
+ debug/xtrace.sh    | 2 +-
+ elf/Makefile       | 4 +++-
+ elf/ldd.bash.in    | 2 +-
+ elf/sotruss.sh     | 2 +-
+ malloc/Makefile    | 5 +++--
+ malloc/memusage.sh | 2 +-
+ timezone/Makefile  | 3 ++-
+ 8 files changed, 15 insertions(+), 10 deletions(-)
+
+diff --git a/debug/Makefile b/debug/Makefile
+index 96029f32ee..cbbdeda277 100644
+--- a/debug/Makefile
++++ b/debug/Makefile
+@@ -238,7 +238,8 @@ $(objpfx)pcprofiledump: $(objpfx)pcprofiledump.o
+ 
+ $(objpfx)xtrace: xtrace.sh
+ 	rm -f $@.new
+-	sed -e 's|@VERSION@|$(version)|' -e 's|@SLIBDIR@|$(sLIBdir)|' \
+-	    -e 's|@BINDIR@|$(bindir)|' -e 's|@PKGVERSION@|$(PKGVERSION)|' \
++	sed -e 's|@BASH@|$(BASH)|' -e 's|@VERSION@|$(version)|' \
++	    -e 's|@SLIBDIR@|$(sLIBdir)|' -e 's|@BINDIR@|$(bindir)|' \
++	    -e 's|@PKGVERSION@|$(PKGVERSION)|' \
+ 	    -e 's|@REPORT_BUGS_TO@|$(REPORT_BUGS_TO)|' $^ > $@.new \
+ 	&& rm -f $@ && mv $@.new $@ && chmod +x $@
+diff --git a/debug/xtrace.sh b/debug/xtrace.sh
+index 8c56e01449..c760391a33 100755
+--- a/debug/xtrace.sh
++++ b/debug/xtrace.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#! @BASH@
+ # Copyright (C) 1999-2022 Free Software Foundation, Inc.
+ # This file is part of the GNU C Library.
+ 
+diff --git a/elf/Makefile b/elf/Makefile
+index 3536b6af5e..83521d9dbc 100644
+--- a/elf/Makefile
++++ b/elf/Makefile
+@@ -256,7 +256,8 @@ $(objpfx)sotruss-lib.so: $(common-objpfx)libc.so $(objpfx)ld.so \
+ 	$(common-objpfx)libc_nonshared.a
+ 
+ $(objpfx)sotruss: sotruss.sh $(common-objpfx)config.make
+-	sed -e 's%@VERSION@%$(version)%g' \
++	sed -e 's%@BASH@%$(BASH)%g' \
++	    -e 's%@VERSION@%$(version)%g' \
+ 	    -e 's%@TEXTDOMAINDIR@%$(localedir)%g' \
+ 	    -e 's%@PREFIX@%$(prefix)%g' \
+ 	    -e 's|@PKGVERSION@|$(PKGVERSION)|g' \
+@@ -1363,6 +1364,7 @@ ldd-rewrite = -e 's%@RTLD@%$(rtlddir)/$(rtld-installed-name)%g' \
+ 	      -e 's%@VERSION@%$(version)%g' \
+ 	      -e 's|@PKGVERSION@|$(PKGVERSION)|g' \
+ 	      -e 's|@REPORT_BUGS_TO@|$(REPORT_BUGS_TO)|g' \
++	      -e 's%@BASH@%$(BASH)%g' \
+ 	      -e 's%@TEXTDOMAINDIR@%$(localedir)%g'
+ 
+ ifeq ($(ldd-rewrite-script),no)
+diff --git a/elf/ldd.bash.in b/elf/ldd.bash.in
+index 3253b32ef8..127eb59206 100644
+--- a/elf/ldd.bash.in
++++ b/elf/ldd.bash.in
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#! @BASH@
+ # Copyright (C) 1996-2022 Free Software Foundation, Inc.
+ # This file is part of the GNU C Library.
+ 
+diff --git a/elf/sotruss.sh b/elf/sotruss.sh
+index 22327eac5c..7d15bf4fc8 100755
+--- a/elf/sotruss.sh
++++ b/elf/sotruss.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#! @BASH@
+ # Copyright (C) 2011-2022 Free Software Foundation, Inc.
+ # This file is part of the GNU C Library.
+ 
+diff --git a/malloc/Makefile b/malloc/Makefile
+index 2329cf718a..5d7de4bee7 100644
+--- a/malloc/Makefile
++++ b/malloc/Makefile
+@@ -307,8 +307,9 @@ $(objpfx)mtrace: mtrace.pl
+ 
+ $(objpfx)memusage: memusage.sh
+ 	rm -f $@.new
+-	sed -e 's|@VERSION@|$(version)|' -e 's|@SLIBDIR@|$(sLIBdir)|' \
+-	    -e 's|@BINDIR@|$(bindir)|' -e 's|@PKGVERSION@|$(PKGVERSION)|' \
++	sed -e 's|@BASH@|$(BASH)|' -e 's|@VERSION@|$(version)|' \
++	    -e 's|@SLIBDIR@|$(sLIBdir)|' -e 's|@BINDIR@|$(bindir)|' \
++	    -e 's|@PKGVERSION@|$(PKGVERSION)|' \
+ 	    -e 's|@REPORT_BUGS_TO@|$(REPORT_BUGS_TO)|' $^ > $@.new \
+ 	&& rm -f $@ && mv $@.new $@ && chmod +x $@
+ 
+diff --git a/malloc/memusage.sh b/malloc/memusage.sh
+index f447160b7d..faa4936639 100755
+--- a/malloc/memusage.sh
++++ b/malloc/memusage.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#! @BASH@
+ # Copyright (C) 1999-2022 Free Software Foundation, Inc.
+ # This file is part of the GNU C Library.
+ 
+diff --git a/timezone/Makefile b/timezone/Makefile
+index a789c22d26..d65bdf2391 100644
+--- a/timezone/Makefile
++++ b/timezone/Makefile
+@@ -130,7 +130,8 @@ $(testdata)/XT5: testdata/gen-XT5.sh
+ 	mv $@.tmp $@
+ 
+ $(objpfx)tzselect: tzselect.ksh $(common-objpfx)config.make
+-	sed -e 's|TZDIR=[^}]*|TZDIR=$(zonedir)|' \
++	sed -e 's|/bin/bash|$(BASH)|' \
++	    -e 's|TZDIR=[^}]*|TZDIR=$(zonedir)|' \
+ 	    -e '/TZVERSION=/s|see_Makefile|"$(version)"|' \
+ 	    -e '/PKGVERSION=/s|=.*|="$(PKGVERSION)"|' \
+ 	    -e '/REPORT_BUGS_TO=/s|=.*|="$(REPORT_BUGS_TO)"|' \
+-- 
+2.37.0
+
diff --git a/pkgs/development/mcst/glibc/common.nix b/pkgs/development/mcst/glibc/common.nix
new file mode 100644
index 000000000000..3bea5442e685
--- /dev/null
+++ b/pkgs/development/mcst/glibc/common.nix
@@ -0,0 +1,265 @@
+/*
+  This derivation was modified to use the MCST glibc sources for e2k.
+
+  Build configuration used to build glibc, Info files, and locale
+   information.
+
+   Note that this derivation has multiple outputs and does not respect the
+   standard convention of putting the executables into the first output. The
+   first output is `lib` so that the libraries provided by this derivation
+   can be accessed directly, e.g.
+
+     "${pkgs.glibc}/lib/ld-linux-x86_64.so.2"
+
+   The executables are put into `bin` output and need to be referenced via
+   the `bin` attribute of the main package, e.g.
+
+     "${pkgs.glibc.bin}/bin/ldd".
+
+  The executables provided by glibc typically include `ldd`, `locale`, `iconv`
+  but the exact set depends on the library version and the configuration.
+*/
+
+{
+  stdenv,
+  lib,
+  buildPackages,
+  fetchurl,
+  targetPackages,
+  linuxHeaders ? targetPackages.mcst.linux-headers,
+  gd ? null,
+  libpng ? null,
+  libidn2,
+  bison,
+  python3Minimal,
+}:
+
+{
+  pname,
+  withLinuxHeaders ? true,
+  profilingLibraries ? false,
+  withGd ? false,
+  withLibcrypt ? false,
+  extraBuildInputs ? [ ],
+  extraNativeBuildInputs ? [ ],
+  ...
+}@args:
+
+let
+  version = "2.35";
+  patchSuffix = "-224";
+in
+
+assert withLinuxHeaders -> linuxHeaders != null;
+assert withGd -> gd != null && libpng != null;
+
+stdenv.mkDerivation (
+  {
+    version = version + patchSuffix;
+
+    enableParallelBuilding = true;
+
+    patches = [
+      # Allow NixOS and Nix to handle the locale-archive.
+      ./nix-locale-archive.patch
+
+      # Don't use /etc/ld.so.cache, for non-NixOS systems.
+      ./dont-use-system-ld-so-cache.patch
+
+      # Don't use /etc/ld.so.preload, but /etc/ld-nix.so.preload.
+      ./dont-use-system-ld-so-preload.patch
+
+      /*
+        The command "getconf CS_PATH" returns the default search path
+        "/bin:/usr/bin", which is inappropriate on NixOS machines. This
+        patch extends the search path by "/run/current-system/sw/bin".
+      */
+      ./fix_path_attribute_in_getconf.patch
+
+      # https://github.com/NixOS/nixpkgs/pull/137601
+      ./nix-nss-open-files.patch
+
+      ./0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
+
+      ./fix-unwinding.patch
+    ]
+    ++ lib.optional stdenv.hostPlatform.isMusl ./fix-rpc-types-musl-conflicts.patch
+    ++ lib.optional stdenv.buildPlatform.isDarwin ./darwin-cross-build.patch;
+
+    postPatch = ''
+      # Needed for glibc to build with the gnumake 3.82
+      # http://comments.gmane.org/gmane.linux.lfs.support/31227
+      sed -i 's/ot \$/ot:\n\ttouch $@\n$/' manual/Makefile
+
+      # nscd needs libgcc, and we don't want it dynamically linked
+      # because we don't want it to depend on bootstrap-tools libs.
+      echo "LDFLAGS-nscd += -static-libgcc" >> nscd/Makefile
+
+      # Ensure that `__nss_files_fopen` can still be wrapped by `libredirect`.
+      sed -i -e '/libc_hidden_def (__nss_files_fopen)/d' nss/nss_files_fopen.c
+      sed -i -e '/libc_hidden_proto (__nss_files_fopen)/d' include/nss_files.h
+    ''
+    # FIXME: find a solution for infinite recursion in cross builds.
+    # For now it's hopefully acceptable that IDN from libc doesn't reliably work.
+    + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+
+      # Ensure that libidn2 is found.
+      patch -p 1 <<EOF
+      --- a/inet/idna.c
+      +++ b/inet/idna.c
+      @@ -25,1 +25,1 @@
+      -#define LIBIDN2_SONAME "libidn2.so.0"
+      +#define LIBIDN2_SONAME "${lib.getLib libidn2}/lib/libidn2.so.0"
+      EOF
+    '';
+
+    configureFlags = [
+      "-C"
+      "--enable-add-ons"
+      "--sysconfdir=/etc"
+      "--enable-stack-protector=strong"
+      "--enable-bind-now"
+      (lib.withFeatureAs withLinuxHeaders "headers" "${linuxHeaders}/include")
+      (lib.enableFeature profilingLibraries "profile")
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      (lib.flip lib.withFeature "fp" (
+        stdenv.hostPlatform.gcc.float or (stdenv.hostPlatform.parsed.abi.float or "hard") == "soft"
+      ))
+      "--with-__thread"
+    ]
+    ++ lib.optional withGd "--with-gd"
+    ++ lib.optional (!withLibcrypt) "--disable-crypt";
+
+    makeFlags = [
+      "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
+    ];
+
+    installFlags = [ "sysconfdir=$(out)/etc" ];
+
+    # out as the first output is an exception exclusive to glibc
+    outputs = [
+      "out"
+      "bin"
+      "dev"
+      "static"
+    ];
+
+    strictDeps = true;
+    depsBuildBuild = [ buildPackages.stdenv.cc ];
+    nativeBuildInputs = [
+      bison
+      python3Minimal
+    ]
+    ++ extraNativeBuildInputs;
+    buildInputs = [
+      linuxHeaders
+    ]
+    ++ lib.optionals withGd [
+      gd
+      libpng
+    ]
+    ++ extraBuildInputs;
+
+    env = {
+      linuxHeaders = lib.optionalString withLinuxHeaders linuxHeaders;
+      inherit (stdenv.hostPlatform) is64bit;
+      # Needed to install share/zoneinfo/zone.tab.  Set to impure /bin/sh to
+      # prevent a retained dependency on the bootstrap tools in the stdenv-linux
+      # bootstrap.
+      BASH_SHELL = "/bin/sh";
+
+      NIX_CFLAGS_COMPILE = "-Wno-unused-but-set-variable -Wno-builtin-declaration-mismatch -Wno-strict-aliasing -Wno-uninitialized -Wno-undef";
+    };
+
+    # Used by libgcc, elf-header, and others to determine ABI
+    passthru = {
+      inherit version;
+      minorRelease = version;
+    };
+  }
+
+  // (removeAttrs args [
+    "withLinuxHeaders"
+    "withGd"
+  ])
+  //
+
+    {
+      src = fetchurl {
+        url = "https://dev.mcst.ru/downloads/2026-11-03/glibc-2.35-29.024.tar.gz";
+        hash = "sha256-WzCTWgCkfgqZY00S+4cZt9WFwzLE20S/sod8lUBVMRU=";
+      };
+
+      # Remove absolute paths from `configure' & co.; build out-of-tree.
+      preConfigure = ''
+        export PWD_P=$(type -tP pwd)
+        for i in configure io/ftwtest-sh; do
+            # Can't use substituteInPlace here because replace hasn't been
+            # built yet in the bootstrap.
+            sed -i "$i" -e "s^/bin/pwd^$PWD_P^g"
+        done
+
+        mkdir ../build
+        cd ../build
+
+        configureScript="`pwd`/../$sourceRoot/configure"
+
+        ${lib.optionalString (stdenv.cc.libc != null)
+          ''makeFlags="$makeFlags BUILD_LDFLAGS=-Wl,-rpath,${stdenv.cc.libc}/lib OBJDUMP=${stdenv.cc.bintools.bintools}/bin/objdump"''
+        }
+
+
+      ''
+      + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+        sed -i s/-lgcc_eh//g "../$sourceRoot/Makeconfig"
+
+        cat > config.cache << "EOF"
+        libc_cv_forced_unwind=yes
+        libc_cv_c_cleanup=yes
+        libc_cv_gnu89_inline=yes
+        EOF
+
+        # ./configure has logic like
+        #
+        #     AR=`$CC -print-prog-name=ar`
+        #
+        # This searches various directories in the gcc and its wrapper. In nixpkgs,
+        # this returns the bare string "ar", which is build ar. This can result as
+        # a build failure with the following message:
+        #
+        #     libc_pic.a: error adding symbols: archive has no index; run ranlib to add one
+        #
+        # (Observed cross compiling from aarch64-linux -> armv7l-linux).
+        #
+        # Nixpkgs passes a correct value for AR and friends, so to use the correct
+        # set of tools, we only need to delete this special handling.
+        sed -i \
+          -e '/^AR=/d' \
+          -e '/^AS=/d' \
+          -e '/^LD=/d' \
+          -e '/^OBJCOPY=/d' \
+          -e '/^OBJDUMP=/d' \
+          $configureScript
+      '';
+
+      preBuild = lib.optionalString withGd "unset NIX_DONT_SET_RPATH";
+
+      doCheck = false; # fails
+
+      meta =
+        with lib;
+        {
+          homepage = "https://www.mcst.ru/sources";
+          description = "The GNU C Library (Elbrus 2000)";
+
+          license = licenses.lgpl2Plus;
+
+          maintainers = with maintainers; [
+            highghlow
+          ];
+          platforms = platforms.linux;
+        }
+        // (args.meta or { });
+    }
+)
diff --git a/pkgs/development/mcst/glibc/darwin-cross-build.patch b/pkgs/development/mcst/glibc/darwin-cross-build.patch
new file mode 100644
index 000000000000..b746e6369a07
--- /dev/null
+++ b/pkgs/development/mcst/glibc/darwin-cross-build.patch
@@ -0,0 +1,77 @@
+enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
+* increase ulimit for open files: macOS default of 256 is too low for glibc build system
+* use host version of ar, which is given by environment variable
+* build system uses stamp.os and stamp.oS files, which only differ in case;
+  this fails on macOS, so replace .oS with .o_S
+--- glibc-2.32/Makefile.in	2018-02-01 17:17:18.000000000 +0100
++++ glibc-2.32/Makefile.in	2020-12-27 18:21:30.000000000 +0100
+@@ -6,9 +6,11 @@
+ .PHONY: all install bench
+ 
+ all .DEFAULT:
+-	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
++	ulimit -n 1024; \
++	$(MAKE) -r AR=$$AR PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
+ 
+ install:
++	ulimit -n 1024; \
+ 	LC_ALL=C; export LC_ALL; \
+ 	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
+ 
+--- glibc-2.32/Makerules	2018-02-01 17:17:18.000000000 +0100
++++ glibc-2.32/Makerules	2020-12-27 18:21:30.000000000 +0100
+@@ -847,8 +847,8 @@
+ ifndef objects
+ 
+ # Create the stamp$o files to keep the parent makefile happy.
+-subdir_lib: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$o)
+-$(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$o):
++subdir_lib: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$(subst .oS,.o_S,$o))
++$(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$(subst .oS,.o_S,$o)):
+ 	$(make-target-directory)
+ 	rm -f $@; > $@
+ else
+@@ -859,7 +859,7 @@
+ # The parent will then actually add them all to the archive in the
+ # archive rule, below.
+ define o-iterator-doit
+-$(objpfx)stamp$o: $(o-objects); $$(do-stamp)
++$(objpfx)stamp$(subst .oS,.o_S,$o): $(o-objects); $$(do-stamp)
+ endef
+ define do-stamp
+ $(make-target-directory)
+@@ -875,14 +875,14 @@
+ # on the stamp files built above.
+ define o-iterator-doit
+ $(common-objpfx)$(patsubst %,$(libtype$o),c): \
+-		$(subdirs-stamp-o) $(common-objpfx)stamp$o; $$(do-makelib)
++		$(subdirs-stamp-o) $(common-objpfx)stamp$(subst .oS,.o_S,$o); $$(do-makelib)
+ endef
+ define do-makelib
+ cd $(common-objdir) && \
+ $(AR) $(CREATE_ARFLAGS) $(@F) `cat $(patsubst $(common-objpfx)%,%,$^)`
+ endef
+ subdirs-stamps := $(foreach d,$(subdirs),$(common-objpfx)$d/stamp%)
+-subdirs-stamp-o = $(subst %,$o,$(subdirs-stamps))
++subdirs-stamp-o = $(subst %,$(subst .oS,.o_S,$o),$(subdirs-stamps))
+ ifndef subdir
+ $(subdirs-stamps): subdir_lib;
+ endif
+@@ -893,7 +893,7 @@
+ # This makes all the object files.
+ .PHONY: objects objs libobjs extra-objs
+ objects objs: libobjs extra-objs
+-libobjs: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$o)
++libobjs: $(foreach o,$(object-suffixes-for-libc),$(objpfx)stamp$(subst .oS,.o_S,$o))
+ extra-objs: $(addprefix $(objpfx),$(extra-objs))
+ 
+ # Canned sequence for building an extra library archive.
+@@ -1499,7 +1499,7 @@
+ 	$(rmobjs)
+ define rmobjs
+ $(foreach o,$(object-suffixes-for-libc),
+--rm -f $(objpfx)stamp$o $(o-objects))
++-rm -f $(objpfx)stamp$(subst .oS,.o_S,$o) $(o-objects))
+ endef
+ 
+ # Also remove the dependencies and generated source files.
diff --git a/pkgs/development/mcst/glibc/default.nix b/pkgs/development/mcst/glibc/default.nix
new file mode 100644
index 000000000000..2e461a6d0dce
--- /dev/null
+++ b/pkgs/development/mcst/glibc/default.nix
@@ -0,0 +1,195 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  withLinuxHeaders ? true,
+  profilingLibraries ? false,
+  withGd ? false,
+  withLibcrypt ? false,
+  buildPackages,
+}:
+
+let
+  gdCflags = [
+    "-Wno-error=stringop-truncation"
+    "-Wno-error=missing-attributes"
+    "-Wno-error=array-bounds"
+  ];
+in
+
+(callPackage ./common.nix { inherit stdenv; } {
+  inherit
+    withLinuxHeaders
+    withGd
+    profilingLibraries
+    withLibcrypt
+    ;
+  pname = "glibc-elbrus";
+}).overrideAttrs
+  (previousAttrs: {
+
+    # Note:
+    # Things you write here override, and do not add to,
+    # the values in `common.nix`.
+    # (For example, if you define `patches = [...]` here, it will
+    # override the patches in `common.nix` -- so instead you should
+    # write `patches = (previousAttrs.patches or []) ++ [ ... ]`.
+
+    NIX_NO_SELF_RPATH = true;
+
+    postConfigure = ''
+      # Hack: get rid of the `-static' flag set by the bootstrap stdenv.
+      # This has to be done *after* `configure' because it builds some
+      # test binaries.
+      export NIX_CFLAGS_LINK=
+      export NIX_LDFLAGS_BEFORE=
+
+      export NIX_DONT_SET_RPATH=1
+      unset CFLAGS
+
+      # Apparently --bindir is not respected.
+      makeFlagsArray+=("bindir=$bin/bin" "sbindir=$bin/sbin" "rootsbindir=$bin/sbin")
+    ''
+    + lib.optionalString stdenv.buildPlatform.isDarwin ''
+      # ld-wrapper will otherwise attempt to inject CoreFoundation into ld-linux's RUNPATH
+      export NIX_COREFOUNDATION_RPATH=
+    '';
+
+    # The pie, stackprotector and fortify hardening flags are autodetected by
+    # glibc and enabled by default if supported. Setting it for every gcc
+    # invocation does not work.
+    hardeningDisable = [
+      "fortify"
+      "stackprotector"
+    ];
+
+    env = (previousAttrs.env or { }) // {
+      NIX_CFLAGS_COMPILE =
+        (previousAttrs.env.NIX_CFLAGS_COMPILE or "")
+        + lib.concatStringsSep " " (
+          builtins.concatLists [
+            (lib.optionals withGd gdCflags)
+            # Fix -Werror build failure when building glibc with musl with GCC >= 8, see:
+            # https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-544307798
+            (lib.optional stdenv.hostPlatform.isMusl "-Wno-error=attribute-alias")
+            (lib.optionals ((stdenv.hostPlatform != stdenv.buildPlatform) || stdenv.hostPlatform.isMusl) [
+              # Ignore "error: '__EI___errno_location' specifies less restrictive attributes than its target '__errno_location'"
+              # New warning as of GCC 9
+              # Same for musl: https://github.com/NixOS/nixpkgs/issues/78805
+              "-Wno-error=missing-attributes"
+            ])
+          ]
+        );
+    };
+
+    # When building glibc from bootstrap-tools, we need libgcc_s at RPATH for
+    # any program we run, because the gcc will have been placed at a new
+    # store path than that determined when built (as a source for the
+    # bootstrap-tools tarball)
+    # Building from a proper gcc staying in the path where it was installed,
+    # libgcc_s will now be at {gcc}/lib, and gcc's libgcc will be found without
+    # any special hack.
+    # TODO: remove this hack. Things that rely on this hack today:
+    # - dejagnu: during linux bootstrap tcl SIGSEGVs
+    # - clang-wrapper in cross-compilation
+    # Last attempt: https://github.com/NixOS/nixpkgs/pull/36948
+    preInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+      if [ -f ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so.1 ]; then
+          mkdir -p $out/lib
+          cp ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so.1 $out/lib/libgcc_s.so.1
+          # the .so It used to be a symlink, but now it is a script
+          cp -a ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so $out/lib/libgcc_s.so
+          # wipe out reference to previous libc it was built against
+          chmod +w $out/lib/libgcc_s.so.1
+          # rely on default RUNPATHs of the binary and other libraries
+          # Do no force-pull wrong glibc.
+          patchelf --remove-rpath $out/lib/libgcc_s.so.1
+          # 'patchelf' does not remove the string itself. Wipe out
+          # string reference to avoid possible link to bootstrapTools
+          ${buildPackages.nukeReferences}/bin/nuke-refs $out/lib/libgcc_s.so.1
+      fi
+    '';
+
+    postInstall =
+      (
+        if stdenv.targetPlatform == stdenv.buildPlatform then
+          ''
+            echo SUPPORTED-LOCALES=C.UTF-8/UTF-8 > ../glibc-2*/localedata/SUPPORTED
+            make -j''${NIX_BUILD_CORES:-1} localedata/install-locales
+          ''
+        else
+          lib.optionalString stdenv.buildPlatform.isLinux ''
+            # This is based on http://www.linuxfromscratch.org/lfs/view/development/chapter06/glibc.html
+            # Instead of using their patch to build a build-native localedef,
+            # we simply use the one from buildPackages
+            pushd ../glibc-2*/localedata
+            export I18NPATH=$PWD GCONV_PATH=$PWD/../iconvdata
+            mkdir -p $NIX_BUILD_TOP/${buildPackages.glibc}/lib/locale
+            ${lib.getBin buildPackages.glibc}/bin/localedef \
+              --alias-file=../intl/locale.alias \
+              -i locales/C \
+              -f charmaps/UTF-8 \
+              --prefix $NIX_BUILD_TOP \
+              ${
+                if stdenv.hostPlatform.parsed.cpu.significantByte.name == "littleEndian" then
+                  "--little-endian"
+                else
+                  "--big-endian"
+              } \
+              C.UTF-8
+            cp -r $NIX_BUILD_TOP/${buildPackages.glibc}/lib/locale $out/lib
+            popd
+          ''
+      )
+      + ''
+
+        test -f $out/etc/ld.so.cache && rm $out/etc/ld.so.cache
+
+        if test -n "$linuxHeaders"; then
+            # Include the Linux kernel headers in Glibc, except the `scsi'
+            # subdirectory, which Glibc provides itself.
+            (cd $dev/include && \
+             ln -sv $(ls -d $linuxHeaders/include/* | grep -v scsi\$) .)
+        fi
+
+        # Fix for NIXOS-54 (ldd not working on x86_64).  Make a symlink
+        # "lib64" to "lib".
+        if test -n "$is64bit"; then
+            ln -s lib $out/lib64
+        fi
+
+        # Get rid of more unnecessary stuff.
+        rm -rf $out/var $bin/bin/sln
+
+        # Backwards-compatibility to fix e.g.
+        # "configure: error: Pthreads are required to build libgomp" during `gcc`-build
+        # because it's not actually needed anymore to link against `pthreads` since
+        # it's now part of `libc.so.6` itself, but the gcc build breaks if
+        # this doesn't work.
+        ln -sf $out/lib/libpthread.so.0 $out/lib/libpthread.so
+        ln -sf $out/lib/librt.so.1 $out/lib/librt.so
+        ln -sf $out/lib/libdl.so.2 $out/lib/libdl.so
+        ln -sf $out/lib/libutil.so.1 $out/lib/libutil.so
+        touch $out/lib/libpthread.a
+
+        # Put libraries for static linking in a separate output.  Note
+        # that libc_nonshared.a and libpthread_nonshared.a are required
+        # for dynamically-linked applications.
+        mkdir -p $static/lib
+        mv $out/lib/*.a $static/lib
+        mv $static/lib/lib*_nonshared.a $out/lib
+        # Some of *.a files are linker scripts where moving broke the paths.
+        sed "/^GROUP/s|$out/lib/lib|$static/lib/lib|g" \
+          -i "$static"/lib/*.a
+
+        # Work around a Nix bug: hard links across outputs cause a build failure.
+        cp $bin/bin/getconf $bin/bin/getconf_
+        mv $bin/bin/getconf_ $bin/bin/getconf
+      '';
+
+    separateDebugInfo = true;
+
+    meta = (previousAttrs.meta or { }) // {
+      description = "The GNU C Library (Elbrus 2000)";
+    };
+  })
diff --git a/pkgs/development/mcst/glibc/dont-use-system-ld-so-cache.patch b/pkgs/development/mcst/glibc/dont-use-system-ld-so-cache.patch
new file mode 100644
index 000000000000..0e0315aca270
--- /dev/null
+++ b/pkgs/development/mcst/glibc/dont-use-system-ld-so-cache.patch
@@ -0,0 +1,64 @@
+diff --git a/elf/Makefile b/elf/Makefile
+index 5d666b1b..a5017e9c 100644
+--- a/elf/Makefile
++++ b/elf/Makefile
+@@ -669,14 +669,14 @@ $(objpfx)sln: $(sln-modules:%=$(objpfx)%.o)
+ 
+ $(objpfx)ldconfig: $(ldconfig-modules:%=$(objpfx)%.o)
+ 
+-SYSCONF-FLAGS := -D'SYSCONFDIR="$(sysconfdir)"'
+-CFLAGS-ldconfig.c += $(SYSCONF-FLAGS) -D'LIBDIR="$(libdir)"' \
++PREFIX-FLAGS := -D'PREFIX="$(prefix)"'
++CFLAGS-ldconfig.c += $(PREFIX-FLAGS) -D'LIBDIR="$(libdir)"' \
+ 		    -D'SLIBDIR="$(slibdir)"'
+ libof-ldconfig = ldconfig
+-CFLAGS-dl-cache.c += $(SYSCONF-FLAGS)
+-CFLAGS-cache.c += $(SYSCONF-FLAGS)
+-CFLAGS-rtld.c += $(SYSCONF-FLAGS)
+-CFLAGS-dl-usage.c += $(SYSCONF-FLAGS) \
++CFLAGS-dl-cache.c += $(PREFIX-FLAGS)
++CFLAGS-cache.c += $(PREFIX-FLAGS)
++CFLAGS-rtld.c += $(PREFIX-FLAGS)
++CFLAGS-dl-usage.c += $(PREFIX-FLAGS) \
+   -D'RTLD="$(rtlddir)/$(rtld-installed-name)"'
+ 
+ cpp-srcs-left := $(all-rtld-routines:=.os)
+diff --git a/elf/dl-diagnostics.c b/elf/dl-diagnostics.c
+index bef224b3..8e166b12 100644
+--- a/elf/dl-diagnostics.c
++++ b/elf/dl-diagnostics.c
+@@ -205,7 +205,7 @@ print_paths (void)
+ {
+   _dl_diagnostics_print_labeled_string ("path.prefix", PREFIX);
+   _dl_diagnostics_print_labeled_string ("path.rtld", RTLD);
+-  _dl_diagnostics_print_labeled_string ("path.sysconfdir", SYSCONFDIR);
++  _dl_diagnostics_print_labeled_string ("path.sysconfdir", PREFIX "/etc");
+
+   unsigned int index = 0;
+   static const char *system_dirs = SYSTEM_DIRS "\0";
+diff --git a/elf/ldconfig.c b/elf/ldconfig.c
+index 28ed637a..6f07b79a 100644
+--- a/elf/ldconfig.c
++++ b/elf/ldconfig.c
+@@ -57,7 +57,7 @@
+ #define TLS_HWCAP_BIT 63
+ 
+ #ifndef LD_SO_CONF
+-# define LD_SO_CONF SYSCONFDIR "/ld.so.conf"
++# define LD_SO_CONF PREFIX "/etc/ld.so.conf"
+ #endif
+ 
+ /* Get libc version number.  */
+diff --git a/sysdeps/generic/dl-cache.h b/sysdeps/generic/dl-cache.h
+index 964d50a4..2224d651 100644
+--- a/sysdeps/generic/dl-cache.h
++++ b/sysdeps/generic/dl-cache.h
+@@ -35,7 +35,7 @@
+ #endif
+ 
+ #ifndef LD_SO_CACHE
+-# define LD_SO_CACHE SYSCONFDIR "/ld.so.cache"
++# define LD_SO_CACHE PREFIX "/etc/ld.so.cache"
+ #endif
+ 
+ #ifndef add_system_dir
diff --git a/pkgs/development/mcst/glibc/dont-use-system-ld-so-preload.patch b/pkgs/development/mcst/glibc/dont-use-system-ld-so-preload.patch
new file mode 100644
index 000000000000..894e2a11cf87
--- /dev/null
+++ b/pkgs/development/mcst/glibc/dont-use-system-ld-so-preload.patch
@@ -0,0 +1,12 @@
+diff -ru glibc-2.20-orig/elf/rtld.c glibc-2.20/elf/rtld.c
+--- glibc-2.20-orig/elf/rtld.c	2014-09-07 10:09:09.000000000 +0200
++++ glibc-2.20/elf/rtld.c	2014-10-27 11:32:25.203043157 +0100
+@@ -1513,7 +1513,7 @@
+      open().  So we do this first.  If it succeeds we do almost twice
+      the work but this does not matter, since it is not for production
+      use.  */
+-  static const char preload_file[] = "/etc/ld.so.preload";
++  static const char preload_file[] = "/etc/ld-nix.so.preload";
+   if (__glibc_unlikely (__access (preload_file, R_OK) == 0))
+     {
+       /* Read the contents of the file.  */
diff --git a/pkgs/development/mcst/glibc/fix-rpc-types-musl-conflicts.patch b/pkgs/development/mcst/glibc/fix-rpc-types-musl-conflicts.patch
new file mode 100644
index 000000000000..19f8bfc7cce8
--- /dev/null
+++ b/pkgs/development/mcst/glibc/fix-rpc-types-musl-conflicts.patch
@@ -0,0 +1,38 @@
+@@ -, +, @@ 
+---
+ sunrpc/rpc/types.h | 22 ++++++----------------
+ 1 file changed, 6 insertions(+), 16 deletions(-)
+--- a/sunrpc/rpc/types.h	
++++ a/sunrpc/rpc/types.h	
+@@ -69,24 +69,14 @@ typedef unsigned long rpcport_t;
+ #include <sys/types.h>
+ #endif
+ 
+-#if defined __APPLE_CC__ || defined __FreeBSD__
+-# define __u_char_defined
+-# define __daddr_t_defined
+-#endif
+-
+-#ifndef __u_char_defined
+-typedef __u_char u_char;
+-typedef __u_short u_short;
+-typedef __u_int u_int;
+-typedef __u_long u_long;
+-typedef __quad_t quad_t;
+-typedef __u_quad_t u_quad_t;
+-typedef __fsid_t fsid_t;
++/* IMPORTANT NOTE: This has been modified to build against the musl C
++ * library and it probably now ONLY builds with the musl C library.
++ *
++ * See: https://sourceware.org/bugzilla/show_bug.cgi?id=21604
++ */
+ # define __u_char_defined
+-#endif
+ #ifndef __daddr_t_defined
+-typedef __daddr_t daddr_t;
+-typedef __caddr_t caddr_t;
++typedef int daddr_t;
+ # define __daddr_t_defined
+ #endif
+ 
+-- 
diff --git a/pkgs/development/mcst/glibc/fix-unwinding.patch b/pkgs/development/mcst/glibc/fix-unwinding.patch
new file mode 100644
index 000000000000..156df2340791
--- /dev/null
+++ b/pkgs/development/mcst/glibc/fix-unwinding.patch
@@ -0,0 +1,64 @@
+commit 6cd7fde11bf00ff38cce36849830c75ac4e465c9
+Author: highghlow <highghlow@proton.me>
+Date:   Tue Nov 24 01:10:10 2026 +0300
+
+    Fix unwinding
+
+diff --git a/sysdeps/e2k/jmpbuf-unwind.h b/sysdeps/e2k/jmpbuf-unwind.h
+index 3002035ac6..8c0c43bb35 100644
+--- a/sysdeps/e2k/jmpbuf-unwind.h
++++ b/sysdeps/e2k/jmpbuf-unwind.h
+@@ -4,6 +4,10 @@
+
+ /* Definitions of E2K-specific register types and macros.  */
+
++#ifndef _Unwind_GetPCSP
++extern _Unwind_Word _Unwind_GetPCSP (struct _Unwind_Context *);
++#endif
++
+ #define	E2K_VA_SIZE	48
+ #define	E2K_VA_MSB	(E2K_VA_SIZE - 1)
+
+diff --git a/sysdeps/e2k/unwind-arch.h b/sysdeps/e2k/unwind-arch.h
+index 442a5d479d..9edb96e86a 100644
+--- a/sysdeps/e2k/unwind-arch.h
++++ b/sysdeps/e2k/unwind-arch.h
+@@ -5,6 +5,9 @@
+ #define UNWIND_LINK_FRAME_STATE_FOR 1
+ #define UNWIND_LINK_FRAME_ADJUSTMENT 0
+
++#ifndef _Unwind_GetPCSP
++extern _Unwind_Word _Unwind_GetPCSP (struct _Unwind_Context *);
++#endif
+
+ #define UNWIND_LINK_EXTRA_FIELDS \
+   __typeof (_Unwind_GetPCSP) *ptr__Unwind_GetPCSP;
+diff --git a/sysdeps/generic/unwind-resume.c b/sysdeps/generic/unwind-resume.c
+index 563708e3fc..0c3fbf9fdc 100644
+--- a/sysdeps/generic/unwind-resume.c
++++ b/sysdeps/generic/unwind-resume.c
+@@ -21,6 +21,10 @@
+ #include <sysdep.h>
+ #include <unwind-resume.h>
+
++#ifndef _Unwind_GetPCSP
++extern _Unwind_Word _Unwind_GetPCSP (struct _Unwind_Context *);
++#endif
++
+ static struct unwind_link *
+ link (void)
+ {
+diff --git a/sysdeps/generic/unwind.h b/sysdeps/generic/unwind.h
+index d189d9ca61..126fa24ae1 100644
+--- a/sysdeps/generic/unwind.h
++++ b/sysdeps/generic/unwind.h
+@@ -165,6 +165,9 @@ extern void _Unwind_SetIP (struct _Unwind_Context *, _Unwind_Ptr);
+ extern _Unwind_Word _Unwind_GetCFA (struct _Unwind_Context *);
+
+ #ifdef __e2k__
++#ifndef _Unwind_GetPCSP
++extern _Unwind_Word _Unwind_GetPCSP (struct _Unwind_Context *);
++#endif
+ /* @@@ Retrieve the PCSP of the context preceding the given one.  */
+ extern _Unwind_Word _Unwind_GetPCSP (struct _Unwind_Context *);
+ #endif /* __e2k__  */
diff --git a/pkgs/development/mcst/glibc/fix_path_attribute_in_getconf.patch b/pkgs/development/mcst/glibc/fix_path_attribute_in_getconf.patch
new file mode 100644
index 000000000000..714e49db5607
--- /dev/null
+++ b/pkgs/development/mcst/glibc/fix_path_attribute_in_getconf.patch
@@ -0,0 +1,6 @@
+diff -ubr glibc-2.17-orig/sysdeps/unix/confstr.h glibc-2.17/sysdeps/unix/confstr.h
+--- glibc-2.17-orig/sysdeps/unix/confstr.h	2013-06-03 22:01:44.829726968 +0200
++++ glibc-2.17/sysdeps/unix/confstr.h	2013-06-03 22:04:39.469376740 +0200
+@@ -1 +1 @@
+-#define	CS_PATH	"/bin:/usr/bin"
++#define	CS_PATH	"/run/current-system/sw/bin:/bin:/usr/bin"
diff --git a/pkgs/development/mcst/glibc/info.nix b/pkgs/development/mcst/glibc/info.nix
new file mode 100644
index 000000000000..9cc0541dc9e2
--- /dev/null
+++ b/pkgs/development/mcst/glibc/info.nix
@@ -0,0 +1,30 @@
+{
+  callPackage,
+  texinfo,
+  perl,
+}:
+
+callPackage ./common.nix { } {
+  pname = "glibc-info";
+
+  outputs = [ "out" ];
+
+  configureFlags = [ "--enable-add-ons" ];
+
+  extraNativeBuildInputs = [
+    texinfo
+    perl
+  ];
+
+  buildPhase = "make info";
+
+  # I don't know why the info is not generated in 'build'
+  # Somehow building the info still does not work, because the final
+  # libc.info hasn't a Top node.
+  installPhase = ''
+    mkdir -p "$out/share/info"
+    cp -v "manual/"*.info* "$out/share/info"
+  '';
+
+  meta.description = "GNU Info manual of the GNU C Library";
+}
diff --git a/pkgs/development/mcst/glibc/locales-builder.sh b/pkgs/development/mcst/glibc/locales-builder.sh
new file mode 100644
index 000000000000..d91f936c937b
--- /dev/null
+++ b/pkgs/development/mcst/glibc/locales-builder.sh
@@ -0,0 +1,18 @@
+if [ -e .attrs.sh ]; then source .attrs.sh; fi
+# Glibc cannot have itself in its RPATH.
+export NIX_NO_SELF_RPATH=1
+
+source $stdenv/setup
+
+postConfigure() {
+    # Hack: get rid of the `-static' flag set by the bootstrap stdenv.
+    # This has to be done *after* `configure' because it builds some
+    # test binaries.
+    export NIX_CFLAGS_LINK=
+    export NIX_LDFLAGS_BEFORE=
+
+    export NIX_DONT_SET_RPATH=1
+    unset CFLAGS
+}
+
+genericBuild
diff --git a/pkgs/development/mcst/glibc/locales.nix b/pkgs/development/mcst/glibc/locales.nix
new file mode 100644
index 000000000000..05c57324dac5
--- /dev/null
+++ b/pkgs/development/mcst/glibc/locales.nix
@@ -0,0 +1,83 @@
+/*
+  This function builds just the `lib/locale/locale-archive' file from
+  Glibc and nothing else.  If `allLocales' is true, all supported
+  locales are included; otherwise, just the locales listed in
+  `locales'.  See localedata/SUPPORTED in the Glibc source tree for
+  the list of all supported locales:
+  https://sourceware.org/git/?p=glibc.git;a=blob;f=localedata/SUPPORTED
+*/
+
+{
+  lib,
+  stdenv,
+  buildPackages,
+  callPackage,
+  writeText,
+  glibc,
+  allLocales ? true,
+  locales ? [ "en_US.UTF-8/UTF-8" ],
+}:
+
+callPackage ./common.nix { inherit stdenv; } {
+  pname = "glibc-locales";
+
+  builder = ./locales-builder.sh;
+
+  outputs = [ "out" ];
+
+  extraNativeBuildInputs = [ glibc ];
+
+  LOCALEDEF_FLAGS = [
+    (if stdenv.hostPlatform.isLittleEndian then "--little-endian" else "--big-endian")
+  ];
+
+  buildPhase = ''
+    # Awful hack: `localedef' doesn't allow the path to `locale-archive'
+    # to be overriden, but you *can* specify a prefix, i.e. it will use
+    # <prefix>/<path-to-glibc>/lib/locale/locale-archive.  So we use
+    # $TMPDIR as a prefix, meaning that the locale-archive is placed in
+    # $TMPDIR/nix/store/...-glibc-.../lib/locale/locale-archive.
+    LOCALEDEF_FLAGS+=" --prefix=$TMPDIR"
+
+    mkdir -p $TMPDIR/"${buildPackages.glibc.out}/lib/locale"
+
+    echo 'C.UTF-8/UTF-8 \' >> ../glibc-2*/localedata/SUPPORTED
+
+    # Hack to allow building of the locales (needed since glibc-2.12)
+    sed -i -e 's,^$(rtld-prefix) $(common-objpfx)locale/localedef,localedef $(LOCALEDEF_FLAGS),' ../glibc-2*/localedata/Makefile
+  ''
+  + lib.optionalString (!allLocales) ''
+    # Check that all locales to be built are supported
+    echo -n '${lib.concatMapStrings (s: s + " \\\n") locales}' \
+      | sort -u > locales-to-build.txt
+    cat ../glibc-2*/localedata/SUPPORTED | grep ' \\' \
+      | sort -u > locales-supported.txt
+    comm -13 locales-supported.txt locales-to-build.txt \
+      > locales-unsupported.txt
+    if [[ $(wc -c locales-unsupported.txt) != "0 locales-unsupported.txt" ]]; then
+      cat locales-supported.txt
+      echo "Error: unsupported locales detected:"
+      cat locales-unsupported.txt
+      echo "You should choose from the list above the error."
+      false
+    fi
+
+    echo SUPPORTED-LOCALES='${toString locales}' > ../glibc-2*/localedata/SUPPORTED
+  ''
+  + ''
+    make localedata/install-locales \
+        localedir=$out/lib/locale \
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/lib/locale" "$out/share/i18n"
+    cp -v "$TMPDIR/$NIX_STORE/"*"/lib/locale/locale-archive" "$out/lib/locale"
+    cp -v ../glibc-2*/localedata/SUPPORTED "$out/share/i18n/SUPPORTED"
+  '';
+
+  setupHook = writeText "locales-setup-hook.sh" ''
+    export LOCALE_ARCHIVE=@out@/lib/locale/locale-archive
+  '';
+
+  meta.description = "Locale information for the GNU C Library";
+}
diff --git a/pkgs/development/mcst/glibc/mtrace.nix b/pkgs/development/mcst/glibc/mtrace.nix
new file mode 100644
index 000000000000..4dbcb19af2a4
--- /dev/null
+++ b/pkgs/development/mcst/glibc/mtrace.nix
@@ -0,0 +1,40 @@
+{ glibc, perl }:
+
+# Small wrapper which only exposes `mtrace(3)` from `glibc`. This can't be placed
+# into `glibc` itself because it depends on Perl which would mean that the final
+# `glibc` inside a stdenv bootstrap has a dependency `glibc -> perl -> bootstrap tools`,
+# so this is now in its own package that isn't used for bootstrapping.
+#
+# `glibc` needs to be overridden here because it's still needed to `./configure` the source in order
+# to have a build environment where we can call the needed make target.
+
+glibc.overrideAttrs (oldAttrs: {
+  pname = "glibc-mtrace";
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir malloc
+    make -C ../glibc-${glibc.minorRelease}/malloc objdir=`pwd` `pwd`/malloc/mtrace;
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv malloc/mtrace $out/bin/
+  '';
+
+  # Perl checked during configure
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ perl ];
+  # Perl shebang used for `mtrace`.
+  buildInputs = oldAttrs.buildInputs ++ [ perl ];
+
+  # Reset a few things declared by `pkgs.glibc`.
+  outputs = [ "out" ];
+  separateDebugInfo = false;
+
+  meta = oldAttrs.meta // {
+    description = "Perl script used to interpret and provide human readable output of the trace log contained in the file mtracedata, whose contents were produced by mtrace(3).";
+  };
+})
diff --git a/pkgs/development/mcst/glibc/multi.nix b/pkgs/development/mcst/glibc/multi.nix
new file mode 100644
index 000000000000..1caf1733206c
--- /dev/null
+++ b/pkgs/development/mcst/glibc/multi.nix
@@ -0,0 +1,38 @@
+{
+  runCommand,
+  glibc,
+  glibc32,
+}:
+
+let
+  nameVersion = builtins.parseDrvName glibc.name;
+  glibc64 = glibc;
+in
+runCommand "${nameVersion.name}-multi-${nameVersion.version}"
+  # out as the first output is an exception exclusive to glibc
+  {
+    outputs = [
+      "out"
+      "bin"
+      "dev"
+    ];
+  } # TODO: no static version here (yet)
+  ''
+    mkdir -p "$out/lib"
+    ln -s '${glibc64.out}'/lib/* "$out/lib"
+    ln -s '${glibc32.out}/lib' "$out/lib/32"
+    ln -s lib "$out/lib64"
+
+    # fixing ldd RLTDLIST
+    mkdir -p "$bin/bin"
+    cp -s '${glibc64.bin}'/bin/* "$bin/bin/"
+    rm "$bin/bin/ldd"
+    sed -e "s|^RTLDLIST=.*$|RTLDLIST=\"$out/lib/ld-linux-x86-64.so.2 $out/lib/32/ld-linux.so.2\"|g" \
+        '${glibc64.bin}/bin/ldd' > "$bin/bin/ldd"
+    chmod +x "$bin/bin/ldd"
+
+    mkdir "$dev"
+    cp -rs '${glibc32.dev}'/include "$dev/"
+    chmod +w -R "$dev"
+    cp -rsf '${glibc64.dev}'/include "$dev/"
+  ''
diff --git a/pkgs/development/mcst/glibc/nix-locale-archive.patch b/pkgs/development/mcst/glibc/nix-locale-archive.patch
new file mode 100644
index 000000000000..2fedf2a7a7db
--- /dev/null
+++ b/pkgs/development/mcst/glibc/nix-locale-archive.patch
@@ -0,0 +1,121 @@
+diff --git a/locale/loadarchive.c b/locale/loadarchive.c
+index 512769eaec..171dbb4ad9 100644
+--- a/locale/loadarchive.c
++++ b/locale/loadarchive.c
+@@ -123,6 +123,23 @@ calculate_head_size (const struct locarhead *h)
+   return MAX (namehash_end, MAX (string_end, locrectab_end));
+ }
+ 
++static int
++open_locale_archive (void)
++{
++  int fd = -1;
++  char *versioned_path = getenv ("LOCALE_ARCHIVE_2_27");
++  char *path = getenv ("LOCALE_ARCHIVE");
++  if (versioned_path)
++    fd = __open_nocancel (versioned_path, O_RDONLY|O_LARGEFILE|O_CLOEXEC);
++  if (path && fd < 0)
++    fd = __open_nocancel (path, O_RDONLY|O_LARGEFILE|O_CLOEXEC);
++  if (fd < 0)
++    fd = __open_nocancel (archfname, O_RDONLY|O_LARGEFILE|O_CLOEXEC);
++  if (fd < 0)
++    fd = __open_nocancel ("/usr/lib/locale/locale-archive", O_RDONLY|O_LARGEFILE|O_CLOEXEC);
++  return fd;
++}
++
+ 
+ /* Find the locale *NAMEP in the locale archive, and return the
+    internalized data structure for its CATEGORY data.  If this locale has
+@@ -202,7 +219,7 @@ _nl_load_locale_from_archive (int category, const char **namep)
+       archmapped = &headmap;
+ 
+       /* The archive has never been opened.  */
+-      fd = __open_nocancel (archfname, O_RDONLY|O_LARGEFILE|O_CLOEXEC);
++      fd = open_locale_archive ();
+       if (fd < 0)
+ 	/* Cannot open the archive, for whatever reason.  */
+ 	return NULL;
+@@ -397,8 +414,7 @@ _nl_load_locale_from_archive (int category, const char **namep)
+ 	  if (fd == -1)
+ 	    {
+ 	      struct __stat64_t64 st;
+-	      fd = __open_nocancel (archfname,
+-				    O_RDONLY|O_LARGEFILE|O_CLOEXEC);
++	      fd = open_locale_archive();
+ 	      if (fd == -1)
+ 		/* Cannot open the archive, for whatever reason.  */
+ 		return NULL;
+diff --git a/locale/programs/locale.c b/locale/programs/locale.c
+index ca0a95be99..e484783402 100644
+--- a/locale/programs/locale.c
++++ b/locale/programs/locale.c
+@@ -633,6 +633,24 @@ nameentcmp (const void *a, const void *b)
+ }
+ 
+ 
++static int
++open_locale_archive (void)
++{
++  int fd = -1;
++  char *versioned_path = getenv ("LOCALE_ARCHIVE_2_27");
++  char *path = getenv ("LOCALE_ARCHIVE");
++  if (versioned_path)
++    fd = open64 (versioned_path, O_RDONLY);
++  if (path && fd < 0)
++    fd = open64 (path, O_RDONLY);
++  if (fd < 0)
++    fd = open64 (ARCHIVE_NAME, O_RDONLY);
++  if (fd < 0)
++    fd = open64 ("/usr/lib/locale/locale-archive", O_RDONLY);
++  return fd;
++}
++
++
+ static int
+ write_archive_locales (void **all_datap, char *linebuf)
+ {
+@@ -645,7 +663,7 @@ write_archive_locales (void **all_datap, char *linebuf)
+   int fd, ret = 0;
+   uint32_t cnt;
+ 
+-  fd = open64 (ARCHIVE_NAME, O_RDONLY);
++  fd = open_locale_archive ();
+   if (fd < 0)
+     return 0;
+ 
+diff --git a/locale/programs/locarchive.c b/locale/programs/locarchive.c
+index f38e835c52..779a3199fc 100644
+--- a/locale/programs/locarchive.c
++++ b/locale/programs/locarchive.c
+@@ -117,6 +117,22 @@ prepare_address_space (int fd, size_t total, size_t *reserved, int *xflags,
+ }
+ 
+ 
++static int
++open_locale_archive (const char * archivefname, int flags)
++{
++  int fd = -1;
++  char *versioned_path = getenv ("LOCALE_ARCHIVE_2_27");
++  char *path = getenv ("LOCALE_ARCHIVE");
++  if (versioned_path)
++    fd = open64 (versioned_path, flags);
++  if (path && fd < 0)
++    fd = open64 (path, flags);
++  if (fd < 0)
++    fd = open64 (archivefname, flags);
++  return fd;
++}
++
++
+ static void
+ create_archive (const char *archivefname, struct locarhandle *ah)
+ {
+@@ -578,7 +594,7 @@ open_archive (struct locarhandle *ah, bool readonly)
+   while (1)
+     {
+       /* Open the archive.  We must have exclusive write access.  */
+-      fd = open64 (archivefname, readonly ? O_RDONLY : O_RDWR);
++      fd = open_locale_archive (archivefname, readonly ? O_RDONLY : O_RDWR);
+       if (fd == -1)
+ 	{
+ 	  /* Maybe the file does not yet exist? If we are opening
diff --git a/pkgs/development/mcst/glibc/nix-nss-open-files.patch b/pkgs/development/mcst/glibc/nix-nss-open-files.patch
new file mode 100644
index 000000000000..9a515c4662e2
--- /dev/null
+++ b/pkgs/development/mcst/glibc/nix-nss-open-files.patch
@@ -0,0 +1,51 @@
+diff --git a/nss/nss_files/files-XXX.c b/nss/nss_files/files-XXX.c
+index 1db9e46127..3a567e0224 100644
+--- a/nss/nss_files/files-XXX.c
++++ b/nss/nss_files/files-XXX.c
+@@ -75,8 +75,20 @@ internal_setent (FILE **stream)
+ 
+   if (*stream == NULL)
+     {
+-      *stream = __nss_files_fopen (DATAFILE);
+-
++      const char *file = DATAFILE;
++
++      #ifdef NIX_DATAFILE
++      // use the Nix environment variable such as `NIX_ETC_PROTOCOLS`
++      char *path = secure_getenv (NIX_DATAFILE);
++
++      // if the environment variable is set, then read from the /nix/store entry instead
++      if (path && path[0]) {
++        file = path;
++      }
++      #endif
++      
++      *stream = __nss_files_fopen (file);
++    
+       if (*stream == NULL)
+ 	status = errno == EAGAIN ? NSS_STATUS_TRYAGAIN : NSS_STATUS_UNAVAIL;
+     }
+diff --git a/nss/nss_files/files-proto.c b/nss/nss_files/files-proto.c
+index c30bedc0aa..b321e68d3c 100644
+--- a/nss/nss_files/files-proto.c
++++ b/nss/nss_files/files-proto.c
+@@ -23,6 +23,7 @@ NSS_DECLARE_MODULE_FUNCTIONS (files)
+ 
+ #define ENTNAME		protoent
+ #define DATABASE	"protocols"
++#define NIX_DATAFILE "NIX_ETC_PROTOCOLS"
+ 
+ struct protoent_data {};
+ 
+diff --git a/nss/nss_files/files-service.c b/nss/nss_files/files-service.c
+index bfc2590699..0bff36aee5 100644
+--- a/nss/nss_files/files-service.c
++++ b/nss/nss_files/files-service.c
+@@ -24,6 +24,7 @@ NSS_DECLARE_MODULE_FUNCTIONS (files)
+ 
+ #define ENTNAME		servent
+ #define DATABASE	"services"
++#define NIX_DATAFILE "NIX_ETC_SERVICES"
+ 
+ struct servent_data {};
+ 
diff --git a/pkgs/development/mcst/glibc/rpcgen-path.patch b/pkgs/development/mcst/glibc/rpcgen-path.patch
new file mode 100644
index 000000000000..3349449d9163
--- /dev/null
+++ b/pkgs/development/mcst/glibc/rpcgen-path.patch
@@ -0,0 +1,54 @@
+diff -ru glibc-2.18-orig/sunrpc/rpc_main.c glibc-2.18/sunrpc/rpc_main.c
+--- glibc-2.18-orig/sunrpc/rpc_main.c	2013-08-11 00:52:55.000000000 +0200
++++ glibc-2.18/sunrpc/rpc_main.c	2013-11-15 12:04:48.041006977 +0100
+@@ -78,7 +78,7 @@
+ 
+ static const char *svcclosetime = "120";
+ static int cppDefined;	/* explicit path for C preprocessor */
+-static const char *CPP = "/lib/cpp";
++static const char *CPP = "cpp";
+ static const char CPPFLAGS[] = "-C";
+ static char *pathbuf;
+ static int cpp_pid;
+@@ -107,7 +107,6 @@
+ static void open_output (const char *infile, const char *outfile);
+ static void add_warning (void);
+ static void clear_args (void);
+-static void find_cpp (void);
+ static void open_input (const char *infile, const char *define);
+ static int check_nettype (const char *name, const char *list_to_check[]);
+ static void c_output (const char *infile, const char *define,
+@@ -322,25 +321,6 @@
+   argcount = FIXEDARGS;
+ }
+ 
+-/* make sure that a CPP exists */
+-static void
+-find_cpp (void)
+-{
+-  struct stat64 buf;
+-
+-  if (stat64 (CPP, &buf) == 0)
+-    return;
+-
+-  if (cppDefined) /* user specified cpp but it does not exist */
+-    {
+-      fprintf (stderr, _ ("cannot find C preprocessor: %s\n"), CPP);
+-      crash ();
+-    }
+-
+-  /* fall back to system CPP */
+-  CPP = "cpp";
+-}
+-
+ /*
+  * Open input file with given define for C-preprocessor
+  */
+@@ -359,7 +339,6 @@
+   switch (cpp_pid)
+     {
+     case 0:
+-      find_cpp ();
+       putarg (0, CPP);
+       putarg (1, CPPFLAGS);
+       addarg (define);
diff --git a/pkgs/development/mcst/lcc/default.nix b/pkgs/development/mcst/lcc/default.nix
new file mode 100644
index 000000000000..7cdc996c4e5a
--- /dev/null
+++ b/pkgs/development/mcst/lcc/default.nix
@@ -0,0 +1,411 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  wrapCCWith,
+  wrapBintoolsWith,
+  bison,
+  flex,
+  symlinkJoin,
+  cmake,
+  runtimeShell,
+  python3,
+  mcst,
+  breakpointHook,
+}:
+
+# To make the compiler work you need libraries (lcc-libs and glibc), but those
+# need a compiler to compile. To solve this we use the precompiled libraries
+# distributed with lcc.
+#
+# The compiler is built as follows:
+# - lcc-base      -- Contains only the compiler itself and it's proprietary libraries
+# - bintools-unwrapped
+#                 -- The bintools, built from MCST's sources. They don't need an Elbrus
+#                    compiler, so can be compiled at this early stage. Hovewer, the ld
+#                    utility needs it's sysroot set to a library directory, and those
+#                    do need lcc, and so two bintools exist: one with the precompiled
+#                    libraries, and the other with ones built from source
+# - lcc-libs-bin  -- All the precompiled libraries. This has more libraries than the
+#                    `lcc-libs` derivation described below. This includes glibc
+# - bintools-bootstrap
+#                 -- bintools with the precompiled libraries
+# - lcc-bootstrap
+#                 -- A fully working compiler that uses the precompiled libraries
+# - lcc-libs      -- compiler_rt and libgcc
+# - lcc-unwrapped -- The compiler with the lcc-libs which were built from source. It
+#                    doesn't include the libraries from lcc-bootstrap
+# - mcst.glibc    -- glibc built from MCST's sources
+# - bintools      -- bintools with the libraries compiled from source
+# - lcc           -- The final compiler with lcc, bintools and glibc
+
+let
+  # The source of proprietary components. Open-source
+  # components have their own sources. This is used for:
+  # - LCC compiler and libraries
+  # - Glibc (only for bootstrapping)
+
+  elbrus-v4-sources = {
+    url = "https://dev.mcst.ru/downloads/2026-09-09/cross/cross-sp-public-osl-1.31.05.e2k-v4.linux-6.1_64.tgz";
+    hash = "sha256-FsBcIEWNPzYfTHBVG7ISurclPEYORo+AeOUMRL8HYoU=";
+    archName = "Elbrus v4";
+  };
+
+  sources =
+    {
+      elbrus-v3 = {
+        url = "https://dev.mcst.ru/downloads/2026-09-09/cross/cross-sp-public-osl-1.31.05.e2k-v3.linux-6.1_64.tgz";
+        hash = "sha256-8y4XbpcHFV9twQhv1tlIGQReGj9T6rwbqnXcgNNlDI8=";
+        archName = "Elbrus v3";
+      };
+      elbrus-v4 = elbrus-v4-sources;
+      elbrus-v5 = {
+        url = "https://dev.mcst.ru/downloads/2026-09-09/cross/cross-sp-public-osl-1.31.05.e2k-v5.linux-6.1_64.tgz";
+        hash = "sha256-fZw2ZoFe2Mz8UqDwbHoka3jbfclC9PLCgm3FjamM7ss=";
+        archName = "Elbrus v5";
+      };
+      elbrus-v6 = {
+        url = "https://dev.mcst.ru/downloads/2026-09-09/cross/cross-sp-public-osl-1.31.05.e2k-v6.linux-6.1_64.tgz";
+        hash = "sha256-FA26rkJH0htyQhli56fXoO5mUUUkvQKSkP7XOS9EwdQ=";
+        archName = "Elbrus v6";
+      };
+    }
+    .${stdenv.targetPlatform.gcc.arch or "elbrus-v4"} or elbrus-v4-sources;
+
+  src = fetchurl {
+    inherit (sources) url hash;
+    downloadToTemp = true;
+    recursiveHash = true;
+    postFetch = ''
+      mkdir -p $out
+      tar -xzf $downloadedFile -C $out --strip-components=1
+    '';
+  };
+
+  # This derivation contains the lcc and all proprietary
+  # libraries distributed with it. The open-source libs
+  # are built from source in separate derivations
+  lcc-base = stdenvNoCC.mkDerivation {
+    pname = "mcst-lcc";
+    version = "1.31.05";
+    inherit src;
+
+    installPhase = ''
+      mkdir -p $out/include
+      mkdir -p $out/lib
+      mkdir -p $out/bin2
+      mkdir -p $out/bin
+      base=$(echo -n mcst/*)
+      lcc_home=$(echo -n $base/lcc-home/*/*)
+
+      cp $base/bin/* $out/bin
+
+      # LCC intrinsic headers
+      cp -rL $lcc_home/include/* $out/include
+      cp -rL $base/fs/usr/include/asm $out/include
+
+      cp -rL $lcc_home/lib64/*.a $out/lib
+      cp -rL $lcc_home/lib64/*.o $out/lib
+      # .so files in lcc-home are actually absolute
+      # symlinks, which are broken in nix
+      cp -rL $base/fs/usr/lib64/*.so $out/lib
+      # This is actually a linker script pointing to /lib64.
+      # This derivation doesn't have a real libc.
+      rm $out/lib/libc.so
+
+      # Required utilities of the compiler (but not bintools)
+      cp $lcc_home/bin/* $out/bin2
+    '';
+
+    nativeBuildInputs = [
+      makeWrapper
+      autoPatchelfHook
+    ];
+
+    preFixup = ''
+      rm -rf $out/gdb
+      rm -rf $out/binutils
+      rm -rf $out/bin.toolchain
+      rm -rf $out/fs
+    '';
+
+    postFixup = ''
+      for prog in $out/bin/{lcc,cpp,l++,lfortran}; do
+        wrapProgram $prog \
+          --append-flags "-B $out/bin2/" \
+          --append-flags "-B $out/lib/" \
+          --add-flags "-isystem $out/include" \
+          --add-flags "-L$out/lib"
+      done
+    '';
+
+    passthru = {
+      hardeningUnsupportedFlags = [
+        "zerocallusedregs"
+        "strictflexarrays1"
+        "fortify3"
+      ];
+      targetPrefix = "e2k-unknown-linux-gnu-";
+      isGNU = true;
+    };
+
+    meta = with lib; {
+      homepage = "https://dev.mcst.ru/";
+      description = "Elbrus C Compiler for ${sources.archName}";
+      license = licenses.unfree;
+      platforms = [ "x86_64-linux" ];
+      mainProgram = "lcc";
+      maintainers = with maintainers; [ highghlow ];
+    };
+  };
+
+  bintools-unwrapped = stdenv.mkDerivation {
+    pname = "mcst-lcc-bintools";
+    version = "2.41-29.024";
+    src = fetchurl {
+      url = "https://dev.mcst.ru/downloads/2026-11-03/binutils-2.41-29.024.tar.gz";
+      hash = "sha256-cXoDlxoAjTzQj4YWXCK7QbYf3oGf0VyA1E/yK7mdFhQ=";
+    };
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    buildInputs = [
+      flex
+      bison
+    ];
+
+    configureFlags = [
+      "--disable-gprofng"
+      "--target=e2k-mcst-linux-gnu"
+    ];
+
+    hardeningDisable = [ "format" ];
+
+    env = {
+      NIX_CFLAGS_COMPILE = "-std=gnu17";
+    };
+
+    postFixup = ''
+      for f in "$out/bin/e2k-mcst-linux-"*; do
+        base=$(basename "$f")
+        f2="$out/bin/e2k-unknown-''${base#e2k-mcst-}"
+        ln -s $f $f2
+      done
+    '';
+
+    meta = with lib; {
+      homepage = "https://dev.mcst.ru/";
+      description = "Elbrus binutils";
+      license = licenses.gpl3Plus;
+      maintainers = with maintainers; [ highghlow ];
+    };
+  };
+
+  lcc-libs-bin = stdenv.mkDerivation {
+    pname = "mcst-lcc-libs-bin";
+    version = "1.31.05";
+    inherit src;
+
+    installPhase = ''
+      mkdir -p $out/lib $out/usr
+
+      cp -rL mcst/*/fs/lib64/* $out/lib/
+      cp -rL mcst/*/fs/usr/lib64/* $out/lib/
+      ln -s $out/lib/libgcc_s.so.1 $out/lib/libgcc_s.so
+
+      ln -s $out/lib $out/lib64
+      ln -s $out/lib $out/usr/lib64
+
+      cp -rL mcst/*/fs/usr/include $out/include
+    '';
+
+    meta = with lib; {
+      homepage = "https://dev.mcst.ru/";
+      description = "Elbrus libraries for ${sources.archName} (prebuilt)";
+      license = licenses.unfree;
+      maintainers = with maintainers; [ highghlow ];
+    };
+  };
+
+  # For some reason you just can't set `ld` flags directly
+  # in wrapBintoolsWith, so we're doing it here.
+  bintools-bootstrap-unwrapped = symlinkJoin {
+    name = "${bintools-unwrapped.name}-bootstrap-unwrapped";
+    paths = [ bintools-unwrapped ];
+    nativeBuildInputs = [ makeWrapper ];
+    postBuild = ''
+      for prog in $out/bin/e2k-unknown-linux-gnu-ld{,.bfd}; do
+        wrapProgram $prog \
+          --append-flags "--sysroot=${lcc-libs-bin}"
+      done
+    '';
+
+    meta = bintools-unwrapped.meta // {
+      description = bintools-unwrapped.meta.description + " (with prebuilt libraries)";
+    };
+  };
+
+  bintools-bootstrap = wrapBintoolsWith {
+    libc = lcc-libs-bin;
+    bintools = bintools-bootstrap-unwrapped;
+  };
+
+  lcc-bootstrap =
+    (wrapCCWith {
+      cc = lcc-base;
+      bintools = bintools-bootstrap;
+      libc = lcc-libs-bin;
+
+      extraBuildCommands = ''
+        echo "-B ${bintools-bootstrap}/bin/e2k-unknown-linux-gnu-" >> $out/nix-support/cc-cflags
+
+        wrapProgram $out/bin/e2k-unknown-linux-gnu-cpp \
+          --add-flags -E
+      '';
+    }).overrideAttrs
+      (old: {
+        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ makeWrapper ];
+      });
+
+  lcc-libs = stdenv.mkDerivation {
+    pname = "mcst-lcc-libs";
+    version = "1.29.16";
+
+    src = fetchurl {
+      url = "https://dev.mcst.ru/downloads/2026-05-27/lcc-libs-1.29.16.tar.gz";
+      hash = "sha256-XDUD96dHC7T64iQKrxC6A7sLVpNTbNSoH+q1UGgq3eg=";
+    };
+
+    outputs = [
+      "out"
+      "lib"
+      "libcxx"
+    ];
+
+    patches = [
+      ./lcc-libs-add-cpp.patch
+    ];
+
+    nativeBuildInputs = [
+      cmake
+      python3
+      breakpointHook
+    ];
+
+    dontUseCmakeConfigure = true;
+    dontUseCmakeBuild = true;
+    dontUseCmakeInstall = true;
+    CMAKE_POLICY_VERSION_MINIMUM = "3.5";
+
+    buildPhase =
+      let
+        argsCommon =
+          "INSTALL_DIR_LIB=$lib/lib "
+          + "LCC=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-lcc "
+          + "LXX=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-l++ "
+          + "CPP=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-cpp "
+          + "LD=${lcc-bootstrap}/bin/e2k-unknown-linux-gnu-ld "
+          + ''CFLAGS="-Wno-bad-macro-redef" CXXFLAGS="-Wno-bad-macro-redef"'';
+        args = "${argsCommon} INSTALL_DIR_INCLUDE=$out/include";
+        argsCxx = "${argsCommon} INSTALL_DIR_INCLUDE=$libcxx/include";
+      in
+      /* bash */ ''
+        # To add always-present options to the compiler passed
+        # to CMake, the script generates a small wrapper script.
+        # This script has a bash shebang
+
+        substituteInPlace lib/compiler_rt-11.1.0/build.sh \
+          --replace-fail "/bin/bash" "${runtimeShell}"
+
+        mkdir -p $out/lib
+        bash lib/compiler_rt-11.1.0/build.sh ${args}
+        bash lib/GNU/build_libgcc.sh STAGE=1 ${args}
+        bash lib/GNU/build_libgcc.sh STAGE=2 ${args}
+        bash lib/GNU/build_libgcc.sh STAGE=3 ${args}
+        bash lib/GNU/build_libquadmath.sh ${args}
+        bash lib/GNU/build_libstdc++.sh ${argsCxx}
+
+        mkdir -p $libcxx/nix-support
+        echo "-isystem $libcxx/include" > $libcxx/nix-support/libcxx-cxxflags
+        echo "-L$lib/lib -rpath $lib/lib -lstdc++" > $libcxx/nix-support/libcxx-ldflags
+      '';
+    meta = with lib; {
+      homepage = "https://dev.mcst.ru/";
+      description = "Elbrus libraries for ${sources.archName}";
+      # compiler_rt is Apache 2.0
+      # no other licenses are contained in the
+      # sources, but libgcc is clearly GPL3+
+      license =
+        with licenses;
+        AND [
+          asl20
+          gpl3Plus
+        ];
+      maintainers = with maintainers; [ highghlow ];
+    };
+  };
+
+  # Here we include lcc-libs, but it is still "unwrapped"
+  # as it doesn't have the bintools or glibc
+  lcc-unwrapped = symlinkJoin {
+    name = "mcst-lcc";
+    paths = [ lcc-base ];
+    nativeBuildInputs = [ makeWrapper ];
+    postBuild = ''
+      for prog in $out/bin/{lcc,cpp,l++,lfortran}; do
+        wrapProgram $prog \
+          --add-flags "-L${lcc-libs.lib}/lib/" \
+          --add-flags "-isystem ${lcc-libs}/include/" \
+          --add-flags "-isystem ${lcc-libs}/include/e2k-mcst-linux-gnu/ptr64/"
+      done
+    '';
+    passthru = {
+      hardeningUnsupportedFlags = lcc-base.hardeningUnsupportedFlags;
+      targetPrefix = lcc-base.targetPrefix;
+      isGNU = lcc-base.isGNU;
+    };
+    meta = lcc-base.meta;
+  };
+
+  libc = mcst.glibc;
+
+  bintools = wrapBintoolsWith {
+    inherit libc;
+    bintools = bintools-unwrapped;
+  };
+
+  lcc =
+    (wrapCCWith {
+      inherit bintools libc;
+      cc = lcc-unwrapped;
+      libcxx = lcc-libs.libcxx;
+      extraBuildCommands = ''
+        echo "-B ${bintools}/bin/e2k-unknown-linux-gnu-" >> $out/nix-support/cc-cflags
+        echo "-L${lcc-libs.lib}/lib -rpath ${lcc-libs.lib}/lib" >> $out/nix-support/cc-ldflags
+
+        wrapProgram $out/bin/e2k-unknown-linux-gnu-cpp \
+          --add-flags -E
+      '';
+    }).overrideAttrs
+      (old: {
+        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ makeWrapper ];
+      });
+in
+{
+  inherit
+    lcc-base
+    bintools-unwrapped
+    lcc-libs-bin
+    bintools-bootstrap
+    lcc-bootstrap
+    lcc-libs
+    lcc-unwrapped
+    bintools
+    lcc
+    ;
+}
diff --git a/pkgs/development/mcst/lcc/lcc-libs-add-cpp.patch b/pkgs/development/mcst/lcc/lcc-libs-add-cpp.patch
new file mode 100644
index 000000000000..91c3b05e3ee4
--- /dev/null
+++ b/pkgs/development/mcst/lcc/lcc-libs-add-cpp.patch
@@ -0,0 +1,12 @@
+diff --git a/lib/GNU/build_libgcc.sh b/lib/GNU/build_libgcc.sh
+index 1d4552e..22c8290 100755
+--- a/lib/GNU/build_libgcc.sh
++++ b/lib/GNU/build_libgcc.sh
+@@ -151,6 +151,7 @@ libgcc_configure()
+       --disable-multilib \
+       --disable-decimal-float \
+       CC="$LCC" \
++      CPP="$CPP" \
+       CFLAGS="$CFLAGS" \
+       AR="$($LCC -print-prog-name=ar)" \
+       AS="$($LCC -print-prog-name=as)" \
diff --git a/pkgs/development/mcst/linux/default.nix b/pkgs/development/mcst/linux/default.nix
new file mode 100644
index 000000000000..6c2662517ac6
--- /dev/null
+++ b/pkgs/development/mcst/linux/default.nix
@@ -0,0 +1,26 @@
+{
+  stdenv,
+  buildLinux,
+  fetchurl,
+  makeLinuxHeaders,
+}:
+
+let
+  version = "6.1.0";
+  src = fetchurl {
+    url = "https://dev.mcst.ru/downloads/2026-09-30/linux-6.1.0-1.19-open.tgz";
+    hash = "sha256-p47xdhBfDRITn99FLZIHio7cMrJcLWK2k1dRfrDiVT0=";
+  };
+in
+{
+  linux = buildLinux {
+    inherit stdenv version src;
+    modDirVersion = version;
+    defconfig = "mcst_release";
+    enableCommonConfig = false;
+    ignoreConfigErrors = true;
+  };
+  linux-headers = makeLinuxHeaders {
+    inherit src version;
+  };
+}
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index b9084cdd0cb2..0a5a91aadcd6 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -117,6 +117,8 @@ lib.init bootStages
                 buildPackages.arocc
               else if crossSystem.useGccNG or false then
                 buildPackages.gccNGPackages.gcc
+              else if crossSystem.isElbrus or false then
+                buildPackages.mcst.lcc
               else
                 buildPackages.gcc;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5cf0f66f631..b990b5537667 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5706,6 +5706,8 @@ with pkgs;
   # directly if this doesn’t work.
   libglut = if stdenv.hostPlatform.isDarwin then null else freeglut;
 
+  mcst = recurseIntoAttrs (callPackage ../development/mcst { });
+
   mesa =
     if stdenv.hostPlatform.isDarwin then
       callPackage ../development/libraries/mesa/darwin.nix { }
