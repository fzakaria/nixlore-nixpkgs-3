From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Sat, 19 Dec 2026 19:13:13 +0000
Message-ID: <604762.patch.85b03fc2d2e7@nixpkgs.nixlore.dev>
In-Reply-To: <604762@nixpkgs.nixlore.dev>
References: <604762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604762/commits/85b03fc2d2e7ad1753b59ade0754ed4a163bd15d
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole/package.nix            | 31 ++++++++++---------
 .../misc/resholve/resholve-utils.nix          | 17 +++++++---
 2 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
index f0b6365ea13a..6755800005be 100644
--- a/pkgs/by-name/pi/pihole/package.nix
+++ b/pkgs/by-name/pi/pihole/package.nix
@@ -31,7 +31,7 @@
   stateDir ? "/etc/pihole",
 }:
 
-(resholve.mkDerivation (finalAttrs: {
+resholve.mkDerivation (finalAttrs: {
   pname = "pihole";
   version = "6.6";
 
@@ -240,17 +240,7 @@
     tests = nixosTests.pihole-ftl;
   };
 
-  meta = {
-    description = "Black hole for Internet advertisements";
-    homepage = "https://pi-hole.net";
-    changelog = "https://github.com/pi-hole/pi-hole/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.eupl12;
-    maintainers = with lib.maintainers; [ averyvigolo ];
-    platforms = lib.platforms.linux;
-    mainProgram = "pihole";
-  };
-})).overrideAttrs
-  (old: {
+  outerDrvOverlay = final: prev: {
     # Resholve can't fix the hardcoded absolute paths, so substitute them before resholving
     preFixup = ''
       scriptsDir=$out/share/pihole
@@ -259,9 +249,20 @@
         --replace-quiet /etc/.pihole $scriptsDir \
         --replace-quiet /opt/pihole $scriptsDir/advanced/Scripts
     ''
-    + old.preFixup;
+    + prev.preFixup;
 
     passthru = {
-      src = old.passthru.originalSrc;
+      src = prev.passthru.originalSrc;
     };
-  })
+  };
+
+  meta = {
+    description = "Black hole for Internet advertisements";
+    homepage = "https://pi-hole.net";
+    changelog = "https://github.com/pi-hole/pi-hole/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ averyvigolo ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pihole";
+  };
+})
diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index 648de4bddea7..b491ca98e411 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -237,6 +237,7 @@ rec {
     excludeDrvArgNames = [
       "postResholve"
       "solutions"
+      "outerDrvOverlay"
     ];
     extendDrvArgs =
       finalAttrs:
@@ -247,18 +248,19 @@ rec {
         passthru ? { },
         solutions,
         postResholve ? "",
+        outerDrvOverlay ? final: prev: { },
         ...
       }@args:
       {
         pname = "${pname}-unresholved";
         passthru = passthru // {
           # needed to resholve in outer drv
-          inherit postResholve solutions;
+          inherit outerDrvOverlay postResholve solutions;
         };
       };
-    transformDrv =
-      unresholved:
-      stdenv.mkDerivation {
+    transformDrv = lib.fix (
+      transformDrv: unresholved:
+      (stdenv.mkDerivation {
         src = unresholved;
         pname = lib.removeSuffix "-unresholved" unresholved.pname;
         inherit (unresholved) version;
@@ -288,6 +290,11 @@ rec {
         postFixup = unresholved.postResholve;
 
         inherit (unresholved) meta strictDeps __structuredAttrs;
-      };
+      }).overrideAttrs
+        unresholved.outerDrvOverlay
+      // {
+        overrideAttrs = arg: transformDrv (unresholved.overrideAttrs arg);
+      }
+    );
   };
 }
