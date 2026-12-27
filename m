From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] libasyncns: enable strictDeps, structuredAttrs, modernize
Date: Sun, 27 Dec 2026 04:26:00 +0000
Message-ID: <607904.patch.79d7eaf761e5@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/79d7eaf761e58f89a8b3e213459780e59927bfd5
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libasyncns/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libasyncns/package.nix b/pkgs/by-name/li/libasyncns/package.nix
index 54d317d1c7d1..3d583857e905 100644
--- a/pkgs/by-name/li/libasyncns/package.nix
+++ b/pkgs/by-name/li/libasyncns/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace libasyncns/asyncns.c \
-      --replace '<arpa/nameser.h>' '<arpa/nameser_compat.h>'
+      --replace-fail '<arpa/nameser.h>' '<arpa/nameser_compat.h>'
   '';
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
@@ -23,10 +24,19 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_func_realloc_0_nonnull=yes"
   ];
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://0pointer.de/lennart/projects/libasyncns/";
     description = "C library for Linux/Unix for executing name service queries asynchronously";
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libasyncns" ];
   };
 })
