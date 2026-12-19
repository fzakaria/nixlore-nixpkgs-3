From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] cryptomator: migrate to finalAttrs
Date: Sat, 19 Dec 2026 17:10:37 +0000
Message-ID: <604730.patch.b851e9eb456f@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/b851e9eb456f73a5b0de9760f4934063c20854ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed538ae6c733eadaeef0fb6dfb1ff9f9cf571677)
---
 pkgs/by-name/cr/cryptomator/package.nix | 40 ++++++++++++-------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 734152867c52..dff342187ef9 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -16,14 +16,14 @@
 let
   jdk = zulu27.override { enableJavaFX = true; };
 in
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "cryptomator";
   version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cryptomator";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-swFAPTT4kjLTZ63noSu2CeEtMLaaEz3IgqqzM2bikc4=";
   };
 
@@ -31,15 +31,15 @@ maven.buildMavenPackage rec {
   mvnParameters = "-Dmaven.test.skip=true -Plinux-x86_64";
   mvnHash = "sha256-wDkGKkTgodH+jKO07M3C2bpuRsCUAB6p3ci1mRxbeVU=";
   mvnFetchExtraArgs.env = {
-    inherit (env) SOURCE_DATE_EPOCH;
+    inherit (finalAttrs.env) SOURCE_DATE_EPOCH;
   };
 
   # fix for "date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z"
   env.SOURCE_DATE_EPOCH = 315532802; # 1980-01-01T00:00:02Z
 
   preBuild = ''
-    VERSION=${version}
-    SEMVER_STR=${version}
+    VERSION=${finalAttrs.version}
+    SEMVER_STR=${finalAttrs.version}
   '';
 
   # This is based on the instructins in https://github.com/cryptomator/cryptomator/blob/develop/dist/linux/appimage/build.sh
@@ -62,8 +62,8 @@ maven.buildMavenPackage rec {
       --add-flags "-Dcryptomator.ipcSocketPath='@{userhome}/.config/Cryptomator/ipc.socket'" \
       --add-flags "-Dcryptomator.mountPointsDir='@{userhome}/.local/share/Cryptomator/mnt'" \
       --add-flags "-Dcryptomator.showTrayIcon=true" \
-      --add-flags "-Dcryptomator.buildNumber='nix-${src.rev}'" \
-      --add-flags "-Dcryptomator.appVersion='${version}'" \
+      --add-flags "-Dcryptomator.buildNumber='nix-${finalAttrs.src.rev}'" \
+      --add-flags "-Dcryptomator.appVersion='${finalAttrs.version}'" \
       --add-flags "-Djava.net.useSystemProxies=true" \
       --add-flags "-Xss20m" \
       --add-flags "-XX:-UseBASE64Intrinsics" \
@@ -87,19 +87,19 @@ maven.buildMavenPackage rec {
       --set JAVA_HOME "${jdk.home}"
 
     # install desktop entry and icons
-    cp -r ${src}/dist/linux/appimage/resources/AppDir/usr/* $out/
+    cp -r ${finalAttrs.src}/dist/linux/appimage/resources/AppDir/usr/* $out/
     # The directory is read only when copied, enable read to install additional files
     chmod +w -R $out/
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator256.png $out/share/icons/hicolor/256x256/apps/org.cryptomator.Cryptomator.png
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator512.png $out/share/icons/hicolor/512x512/apps/org.cryptomator.Cryptomator.png
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.svg $out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.svg
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.tray-unlocked.svg $out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.tray-unlocked.svg
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.tray.svg $out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.tray.svg
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.tray-unlocked.svg $out/share/icons/hicolor/symbolic/apps/org.cryptomator.Cryptomator.tray-unlocked-symbolic.svg
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.tray.svg $out/share/icons/hicolor/symbolic/apps/org.cryptomator.Cryptomator.tray-symbolic.svg
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.desktop $out/share/applications/org.cryptomator.Cryptomator.desktop
-    cp ${src}/dist/linux/common/org.cryptomator.Cryptomator.metainfo.xml $out/share/metainfo/org.cryptomator.Cryptomator.metainfo.xml
-    cp ${src}/dist/linux/common/application-vnd.cryptomator.vault.xml $out/share/mime/packages/application-vnd.cryptomator.vault.xml
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator256.png $out/share/icons/hicolor/256x256/apps/org.cryptomator.Cryptomator.png
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator512.png $out/share/icons/hicolor/512x512/apps/org.cryptomator.Cryptomator.png
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.svg $out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.svg
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.tray-unlocked.svg $out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.tray-unlocked.svg
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.tray.svg $out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.tray.svg
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.tray-unlocked.svg $out/share/icons/hicolor/symbolic/apps/org.cryptomator.Cryptomator.tray-unlocked-symbolic.svg
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.tray.svg $out/share/icons/hicolor/symbolic/apps/org.cryptomator.Cryptomator.tray-symbolic.svg
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.desktop $out/share/applications/org.cryptomator.Cryptomator.desktop
+    cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.metainfo.xml $out/share/metainfo/org.cryptomator.Cryptomator.metainfo.xml
+    cp ${finalAttrs.src}/dist/linux/common/application-vnd.cryptomator.vault.xml $out/share/mime/packages/application-vnd.cryptomator.vault.xml
 
     runHook postInstall
   '';
@@ -123,7 +123,7 @@ maven.buildMavenPackage rec {
   meta = {
     description = "Free client-side encryption for your cloud files";
     homepage = "https://cryptomator.org";
-    changelog = "https://github.com/cryptomator/cryptomator/releases/tag/${version}";
+    changelog = "https://github.com/cryptomator/cryptomator/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "cryptomator";
     maintainers = with lib.maintainers; [
@@ -136,4 +136,4 @@ maven.buildMavenPackage rec {
       binaryBytecode # deps
     ];
   };
-}
+})
