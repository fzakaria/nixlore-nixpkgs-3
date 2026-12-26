From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] libtheora: use meta.pkgConfigModules
Date: Sat, 26 Dec 2026 20:32:52 +0000
Message-ID: <607759.patch.8f1e1f0cc1a9@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/8f1e1f0cc1a9bc096edd589734ba25a694edd12f
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtheora/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
index c0e9eae40ae7..50f3206ca015 100644
--- a/pkgs/by-name/li/libtheora/package.nix
+++ b/pkgs/by-name/li/libtheora/package.nix
@@ -54,16 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  passthru = {
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      moduleNames = [
-        "theora"
-        "theoradec"
-        "theoraenc"
-      ];
-    };
-  };
+  passthru.tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
 
   __structuredAttrs = true;
 
@@ -74,5 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ getchoo ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    pkgConfigModules = [
+      "theora"
+      "theoradec"
+      "theoraenc"
+    ];
   };
 })
