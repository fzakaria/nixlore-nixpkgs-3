From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] cryptomator: 1.19.7 -> 1.20.0
Date: Sat, 19 Dec 2026 17:10:36 +0000
Message-ID: <604730.patch.d2fe3273da4d@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/d2fe3273da4d898b9156c24c320dac447ca7de63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18b867b7c877a0f073d3c7b958d5cb00519e59b2)
---
 pkgs/by-name/cr/cryptomator/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 10ce29bb5b0d..734152867c52 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -18,18 +18,18 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "cryptomator";
-  version = "1.19.7";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cryptomator";
     tag = version;
-    hash = "sha256-l2A/C1FuxOs6SvW7j7uHM89cZb9ljNpcEO9DvBKr21s=";
+    hash = "sha256-swFAPTT4kjLTZ63noSu2CeEtMLaaEz3IgqqzM2bikc4=";
   };
 
   mvnJdk = jdk;
-  mvnParameters = "-Dmaven.test.skip=true -Plinux";
-  mvnHash = "sha256-Q+ZAQnIMcp5RAIhQqJGnFLluoe5B3RZbT4YLIuzqOe8=";
+  mvnParameters = "-Dmaven.test.skip=true -Plinux-x86_64";
+  mvnHash = "sha256-wDkGKkTgodH+jKO07M3C2bpuRsCUAB6p3ci1mRxbeVU=";
   mvnFetchExtraArgs.env = {
     inherit (env) SOURCE_DATE_EPOCH;
   };
@@ -46,15 +46,13 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin/ $out/share/cryptomator/libs/ $out/share/cryptomator/mods/
+    mkdir -p $out/bin/ $out/share/cryptomator/mods/
 
-    cp target/libs/* $out/share/cryptomator/libs/
     cp target/mods/* target/cryptomator-*.jar $out/share/cryptomator/mods/
 
     makeShellWrapper ${jdk}/bin/java $out/bin/cryptomator \
       --add-flags "--enable-preview" \
       --add-flags "--enable-native-access=org.cryptomator.jfuse.linux.amd64,org.purejava.appindicator" \
-      --add-flags "--class-path '$out/share/cryptomator/libs/*'" \
       --add-flags "--module-path '$out/share/cryptomator/mods'" \
       --add-flags "-Dfile.encoding='utf-8'" \
       --add-flags "-Dcryptomator.logDir='@{userhome}/.local/share/Cryptomator/logs'" \
@@ -73,7 +71,7 @@ maven.buildMavenPackage rec {
       --add-flags "-Dcryptomator.disableUpdateCheck=true" \
       --add-flags "-Dcryptomator.integrationsLinux.trayIconsDir='$out/share/icons/hicolor/symbolic/apps'" \
       --add-flags "--module org.cryptomator.desktop/org.cryptomator.launcher.Cryptomator" \
-      --prefix PATH : "$out/share/cryptomator/libs/:${
+      --prefix PATH : "${
         lib.makeBinPath [
           jdk
           glib
