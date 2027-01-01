From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopenmpt: Add meta.pkgConfigModules, and passthru.tests.pkg-config
Date: Fri, 01 Jan 2027 02:58:28 +0000
Message-ID: <610029.patch.09a4916029b0@nixpkgs.nixlore.dev>
In-Reply-To: <610029@nixpkgs.nixlore.dev>
References: <610029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610029/commits/09a4916029b0424c0084539b4ef7b60f48bcaa2f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenmpt/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 4af1774969a1..be8cf0d84f15 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
   zlib,
   pkg-config,
   mpg123,
@@ -60,7 +61,14 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput share/doc $dev
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+      version = "${finalAttrs.version}+release.autotools";
+    };
+    updateScript = ./update.sh;
+  };
 
   __structuredAttrs = true;
 
@@ -76,5 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ OPNA2608 ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libopenmpt" ];
   };
 })
