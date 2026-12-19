From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] cryptomator: reorder attrs
Date: Sat, 19 Dec 2026 17:10:38 +0000
Message-ID: <604730.patch.107a7fa46859@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/107a7fa468598bb45661efd9ab310bd0ad46a25d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df2d80c95ea79a0090ae2f6d93aa7a4792c44e87)
---
 pkgs/by-name/cr/cryptomator/package.nix | 29 +++++++++++++------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index dff342187ef9..25dca20dfde5 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -37,6 +37,21 @@ maven.buildMavenPackage (finalAttrs: {
   # fix for "date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z"
   env.SOURCE_DATE_EPOCH = 315532802; # 1980-01-01T00:00:02Z
 
+  nativeBuildInputs = [
+    autoPatchelfHook
+    jdk
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    fuse3
+    glib
+    jdk
+    libayatana-appindicator
+    freetype
+  ];
+
   preBuild = ''
     VERSION=${finalAttrs.version}
     SEMVER_STR=${finalAttrs.version}
@@ -104,20 +119,6 @@ maven.buildMavenPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    jdk
-    makeShellWrapper
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    fuse3
-    glib
-    jdk
-    libayatana-appindicator
-    freetype
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
