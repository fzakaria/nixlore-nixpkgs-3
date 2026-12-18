From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cppcheck: reenable pcre support
Date: Fri, 18 Dec 2026 18:09:51 +0000
Message-ID: <604334.patch.9eda738e62f9@nixpkgs.nixlore.dev>
In-Reply-To: <604334@nixpkgs.nixlore.dev>
References: <604334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604334/commits/9eda738e62f9db17dab0341f8bb06b8fa713762d
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppcheck/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index a112ccfec98e..448348d72405 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -12,6 +12,9 @@
   python3,
   which,
 
+  # buildInputs
+  pcre2,
+
   versionCheckHook,
   gitUpdater,
 }:
@@ -43,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    pcre2
     (python3.withPackages (ps: [ ps.pygments ]))
   ];
 
@@ -50,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
     "MATCHCOMPILER=yes"
     "FILESDIR=$(out)/share/cppcheck"
-    "HAVE_RULES=" # Requires pcre1. See https://github.com/cppcheck-opensource/cppcheck/pull/8382
+    "HAVE_RULES=yes"
   ];
 
   enableParallelBuilding = true;
@@ -60,12 +64,17 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   doInstallCheck = true;
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'PCRE_CONFIG = $(shell which pcre2-config)' 'PCRE_CONFIG = $(PKG_CONFIG) libpcre2-8' \
+      --replace-fail '$(shell $(PCRE_CONFIG) --libs8)' '$(shell $(PCRE_CONFIG) --libs libpcre2-8)'
+  ''
   # Expected:
   # Internal Error. MathLib::toDoubleNumber: conversion failed: 1invalid
   #
   # Actual:
   # Internal Error. MathLib::toDoubleNumber: input was not completely consumed: 1invalid
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace test/testmathlib.cpp \
       --replace-fail \
         'ASSERT_THROW_INTERNAL_EQUALS(MathLib::toDoubleNumber("1invalid"), INTERNAL, "Internal Error. MathLib::toDoubleNumber: conversion failed: 1invalid");' \
