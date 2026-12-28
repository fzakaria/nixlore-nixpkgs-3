From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] libmemcached: add {cmake,pkg}ConfigModules and tests
Date: Mon, 28 Dec 2026 03:20:57 +0000
Message-ID: <608326.patch.c62d4ab8cbc8@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/c62d4ab8cbc80901233cbc89a7aa47d19edac8cc
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmemcached/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libmemcached/package.nix b/pkgs/by-name/li/libmemcached/package.nix
index f38d2e938a88..23d2f39d2cf6 100644
--- a/pkgs/by-name/li/libmemcached/package.nix
+++ b/pkgs/by-name/li/libmemcached/package.nix
@@ -10,6 +10,7 @@
   libevent,
   ctestCheckHook,
   memcached,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,6 +61,15 @@ stdenv.mkDerivation (finalAttrs: {
     "memcached_regression_lp583031"
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -68,5 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source C/C++ client library and tools for the memcached server";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    pkgConfigModules = [ "libmemcached" ];
+    cmakeConfigModules = [ "libmemcached" ];
   };
 })
