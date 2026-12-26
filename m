From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nss: add pkgConfigModules and test
Date: Sat, 26 Dec 2026 22:13:33 +0000
Message-ID: <607792.patch.b1f95c8160fe@nixpkgs.nixlore.dev>
In-Reply-To: <607792@nixpkgs.nixlore.dev>
References: <607792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607792/commits/b1f95c8160fe255fa36d92eaee63d580fe72e04f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index daf6a5cf8e3f..cff8e92220fe 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -25,6 +25,7 @@
   nixosTests,
   nss_latest,
   nix-update-script,
+  testers,
 }:
 
 let
@@ -259,13 +260,15 @@ stdenv.mkDerivation rec {
     ];
   };
 
-  passthru.tests =
-    lib.optionalAttrs (lib.versionOlder version nss_latest.version) {
-      inherit (nixosTests) firefox-esr;
-    }
-    // lib.optionalAttrs (lib.versionAtLeast version nss_latest.version) {
-      inherit (nixosTests) firefox;
-    };
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+  }
+  // lib.optionalAttrs (lib.versionOlder version nss_latest.version) {
+    inherit (nixosTests) firefox-esr;
+  }
+  // lib.optionalAttrs (lib.versionAtLeast version nss_latest.version) {
+    inherit (nixosTests) firefox;
+  };
 
   __structuredAttrs = true;
 
@@ -279,5 +282,6 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.mpl20;
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "nss" ];
   };
 }
