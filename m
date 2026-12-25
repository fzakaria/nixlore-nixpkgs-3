From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: 4.3 -> 4.4
Date: Fri, 25 Dec 2026 02:58:50 +0000
Message-ID: <607112.patch.05f39cb0ada6@nixpkgs.nixlore.dev>
In-Reply-To: <607112@nixpkgs.nixlore.dev>
References: <607112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607112/commits/05f39cb0ada6a905e245d47706572297c70cfde8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM 5.3 Flash)
---
 pkgs/by-name/x2/x265/darwin-__rdtsc.patch | 29 -----------------------
 pkgs/by-name/x2/x265/gcc15-fixes.patch    | 24 -------------------
 pkgs/by-name/x2/x265/package.nix          | 22 ++---------------
 3 files changed, 2 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/x2/x265/darwin-__rdtsc.patch
 delete mode 100644 pkgs/by-name/x2/x265/gcc15-fixes.patch

diff --git a/pkgs/by-name/x2/x265/darwin-__rdtsc.patch b/pkgs/by-name/x2/x265/darwin-__rdtsc.patch
deleted file mode 100644
index a052f818af10..000000000000
--- a/pkgs/by-name/x2/x265/darwin-__rdtsc.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 5ad351f7d271d0be0611797542c831898b2f531c Mon Sep 17 00:00:00 2001
-From: Sergei Trofimovich <slyich@gmail.com>
-Date: Sun, 11 Aug 2024 22:09:34 +0100
-Subject: [PATCH] source/test/testharness.h: don't redefine `__rdtsc()` builtin
-
-On darwin clang-16 provides `__rdtsc()` builtin. As a result the build
-fails in `nixpkgs` as:
-
-    source/test/testharness.h:78:24: error: static declaration of '__rdtsc' follows non-static declaration
-    static inline uint32_t __rdtsc(void)
-                           ^
-    x265_3.6/source/test/testharness.h:78:24: note: '__rdtsc' is a builtin with type 2
-
-The change avoid redefinition on targets that define `__rdtsc()` builtin.
----
- source/test/testharness.h | 2 ++
- 1 file changed, 2 insertions(+)
-
---- a/test/testharness.h
-+++ b/test/testharness.h
-@@ -69,6 +69,8 @@ protected:
- #include <intrin.h>
- #elif HAVE_RDTSC
- #include <intrin.h>
-+#elif defined(__has_builtin) && __has_builtin(__rdtsc)
-+/* compiler-provided builtin */
- #elif (!defined(__APPLE__) && (defined (__GNUC__) && (defined(__x86_64__) || defined(__i386__))))
- #include <x86intrin.h>
- #elif ( !defined(__APPLE__) && defined (__GNUC__) && defined(__ARM_NEON__))
diff --git a/pkgs/by-name/x2/x265/gcc15-fixes.patch b/pkgs/by-name/x2/x265/gcc15-fixes.patch
deleted file mode 100644
index ce89375861b9..000000000000
--- a/pkgs/by-name/x2/x265/gcc15-fixes.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 43e696a388ddf4ce5f4b9f756e726544b6310092 Mon Sep 17 00:00:00 2001
-From: ReenigneArcher <reenignearcher@gmail.com>
-Date: Wed, 9 Jul 2025 14:41:33 +0000
-Subject: [PATCH] fix(dynamicHDR10): undefined-uint8_t
-
----
- source/dynamicHDR10/json11/json11.cpp | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/source/dynamicHDR10/json11/json11.cpp b/source/dynamicHDR10/json11/json11.cpp
-index 762577735..c111ebb82 100644
---- a/dynamicHDR10/json11/json11.cpp
-+++ b/dynamicHDR10/json11/json11.cpp
-@@ -22,6 +22,7 @@
- #include "json11.h"
- #include <cassert>
- #include <cmath>
-+#include <cstdint>
- #include <cstdlib>
- #include <cstdio>
- #include <limits>
--- 
-2.49.0
-
diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index d26e0bd2650b..2085ebaea324 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -3,7 +3,6 @@
   gccStdenv,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   nasm,
   testers,
@@ -36,7 +35,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x265";
-  version = "4.3";
+  version = "4.4";
 
   outputs = [
     "out"
@@ -47,26 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Multicorewareinc";
     repo = "x265";
     tag = finalAttrs.version;
-    hash = "sha256-3bBggPwHwMNx3Dkfq6QcgITrYir5+rKiKduXoZUVi18=";
+    hash = "sha256-UkmBCAD3pixSTPEqqAEAZJxqzhps8ymwsL40OyI93+A=";
   };
 
-  patches = [
-    ./darwin-__rdtsc.patch
-    # fix compilation with gcc15
-    # https://bitbucket.org/multicoreware/x265_git/pull-requests/36
-    ./gcc15-fixes.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [
-    # fix build on loongarch64-linux
-    # https://github.com/Multicorewareinc/x265/pull/941
-    (fetchpatch2 {
-      url = "https://github.com/Multicorewareinc/x265/commit/af35fda1b45bd575b713aef979eed9352e7be1ec.patch?full_index=1";
-      stripLen = 2;
-      extraPrefix = "";
-      hash = "sha256-9S/AXFCXx24GK3vK6prKfuSSqAS0DWDN+rCydU8ES2M=";
-    })
-  ];
-
   sourceRoot = "${finalAttrs.src.name}/source";
 
   postPatch = ''
