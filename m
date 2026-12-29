From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fex:_Add_patch_for_compat_with_64=E2=80=90bit_time_?= =?utf-8?q?types_on_x86-32?=
Date: Tue, 29 Dec 2026 10:51:39 +0000
Message-ID: <608875.patch.6cad326f9f22@nixpkgs.nixlore.dev>
In-Reply-To: <608875@nixpkgs.nixlore.dev>
References: <608875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608875/commits/6cad326f9f22d7ec638c7a08e9e20be821292463
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fe/fex/libVDSO-time64-compat.patch        | 60 +++++++++++++++++++
 pkgs/by-name/fe/fex/package.nix               |  5 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fe/fex/libVDSO-time64-compat.patch

diff --git a/pkgs/by-name/fe/fex/libVDSO-time64-compat.patch b/pkgs/by-name/fe/fex/libVDSO-time64-compat.patch
new file mode 100644
index 000000000000..cb965f37ee8f
--- /dev/null
+++ b/pkgs/by-name/fe/fex/libVDSO-time64-compat.patch
@@ -0,0 +1,60 @@
+From d6e51956b4a89d79b63bd772347b02b7303034aa Mon Sep 17 00:00:00 2001
+From: dramforever <dramforever@live.com>
+Date: Tue, 29 Dec 2026 05:43:28 +0800
+Subject: [PATCH] VDSO: Make compatible with -D_TIME_BITS=64 toolchains
+
+Future Nixpkgs will default to -D_TIME_BITS=64 for x86-32. This changes
+the symbol names for some time related functions in libc headers.
+
+Notably, Nixpkgs has its own support for cross compilation, so we can
+just say "I need a cross clang for x86-32", or in actual code,
+pkgsCross.gnu32.buildPackages.clang, and it will be a nicely wrapped and
+prefixed clang with the header flags and "-target" inside. This is how
+all toolchains work in Nixpkgs so it is essentially required. However,
+this does mean that it goes through the same machinery that checks that
+it targets x86-32, and includes -D_TIME_BITS=64.
+
+Explicitly undo this, redefining _TIME_BITS as 32, since we want the
+original 32-bit time symbols in the thunk libraries for the programs
+that use them. clock_gettime64 is already implemented separately.
+---
+ ThunkLibs/libVDSO/libVDSO_Guest.cpp     | 7 +++++++
+ ThunkLibs/libVDSO/libVDSO_interface.cpp | 7 +++++++
+ 2 files changed, 14 insertions(+)
+
+diff --git a/ThunkLibs/libVDSO/libVDSO_Guest.cpp b/ThunkLibs/libVDSO/libVDSO_Guest.cpp
+index 62aa2ee07..b93581b8e 100644
+--- a/ThunkLibs/libVDSO/libVDSO_Guest.cpp
++++ b/ThunkLibs/libVDSO/libVDSO_Guest.cpp
+@@ -6,6 +6,13 @@ desc: Linux VDSO thunking
+ $end_info$
+ */
+ 
++#if __SIZEOF_POINTER__ == 4
++// Toolchains might set _TIME_BITS to 64.
++// We explicitly need the unredirected time32 types.
++#undef _TIME_BITS
++#define _TIME_BITS 32
++#endif
++
+ #include <stdio.h>
+ #include <cstring>
+ 
+diff --git a/ThunkLibs/libVDSO/libVDSO_interface.cpp b/ThunkLibs/libVDSO/libVDSO_interface.cpp
+index 0c85beb28..9a447ea29 100644
+--- a/ThunkLibs/libVDSO/libVDSO_interface.cpp
++++ b/ThunkLibs/libVDSO/libVDSO_interface.cpp
+@@ -1,3 +1,10 @@
++#if __SIZEOF_POINTER__ == 4
++// Toolchains might set _TIME_BITS to 64.
++// We explicitly need the unredirected time32 functions and types.
++#undef _TIME_BITS
++#define _TIME_BITS 32
++#endif
++
+ #include <common/GeneratorInterface.h>
+ 
+ #include <sched.h>
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index e3a0c570c427..1b3421d17877 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -133,6 +133,11 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # https://github.com/FEX-Emu/FEX/pull/6270
+    ./libVDSO-time64-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace FEXCore/include/git_version.h.in \
       --replace-fail "@GIT_HASH_ARRAY@" "" \
