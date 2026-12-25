From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/54] libtheora: use meta.pkgConfigModules
Date: Fri, 25 Dec 2026 13:44:20 +0000
Message-ID: <607221.patch.269fd8e9b0a4@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/269fd8e9b0a4a9a2881eb1e5b94f60c9a44e9f64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134420.O3sLWnGdrAdruBC0uD30L1K7D4uKu5PG8HZ04VMci0I@z>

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
