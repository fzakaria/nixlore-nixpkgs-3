From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merve: add cmakeConfigModules/hasCmakeConfigModules
Date: Mon, 14 Dec 2026 23:06:37 +0000
Message-ID: <602546.patch.6b1c8fc8e8c9@nixpkgs.nixlore.dev>
In-Reply-To: <602546@nixpkgs.nixlore.dev>
References: <602546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602546/commits/6b1c8fc8e8c986959afadd47613f6aa9588e5488
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 396a9de92200af85fd3c1e07c9e63c51cd267bf7)
---
 pkgs/by-name/me/merve/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/merve/package.nix b/pkgs/by-name/me/merve/package.nix
index 08a38426257f..2dc51f02f7cb 100644
--- a/pkgs/by-name/me/merve/package.nix
+++ b/pkgs/by-name/me/merve/package.nix
@@ -49,9 +49,14 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
 
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      versionCheck = true;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     };
   };
 
@@ -63,5 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ aduh95 ];
     platforms = lib.platforms.all;
     pkgConfigModules = [ "merve" ];
+    cmakeConfigModules = [ "merve" ];
   };
 })
