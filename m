From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] cryptomator: sync java flags with upstream
Date: Sat, 19 Dec 2026 17:10:41 +0000
Message-ID: <604730.patch.1ebfd0bc2996@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/1ebfd0bc2996e5c1b15db510fa97e09f409d79cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f303f57bc657b7744ced62f837b48e0f46049cfa)
---
 pkgs/by-name/cr/cryptomator/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index c34bb727cb56..809bef07aa99 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -46,7 +46,7 @@ maven.buildMavenPackage (finalAttrs: {
     freetype
   ];
 
-  # This is based on the instructins in https://github.com/cryptomator/cryptomator/blob/develop/dist/linux/appimage/build.sh
+  # This is based on the instructions in https://github.com/cryptomator/cryptomator/blob/develop/dist/linux/appimage/build.sh
   installPhase = ''
     runHook preInstall
 
@@ -56,24 +56,28 @@ maven.buildMavenPackage (finalAttrs: {
 
     makeShellWrapper ${jdk}/bin/java $out/bin/cryptomator \
       --add-flags "--enable-preview" \
-      --add-flags "--enable-native-access=org.cryptomator.jfuse.linux.amd64,org.purejava.appindicator" \
+      --add-flags "--enable-native-access=javafx.graphics,org.cryptomator.frontend.fuse,org.cryptomator.jfuse.linux.amd64,org.purejava.appindicator" \
       --add-flags "--module-path '$out/share/cryptomator/mods'" \
       --add-flags "-Dfile.encoding='utf-8'" \
+      --add-flags "-Dcryptomator.adminConfigPath='/etc/cryptomator/config.properties'" \
       --add-flags "-Dcryptomator.logDir='@{userhome}/.local/share/Cryptomator/logs'" \
       --add-flags "-Dcryptomator.pluginDir='@{userhome}/.local/share/Cryptomator/plugins'" \
-      --add-flags "-Dcryptomator.settingsPath='@{userhome}/.config/Cryptomator/settings.json'" \
+      --add-flags "-Dcryptomator.settingsPath='@{userhome}/.config/Cryptomator/settings.json:@{userhome}/.Cryptomator/settings.json'" \
       --add-flags "-Dcryptomator.p12Path='@{userhome}/.config/Cryptomator/key.p12'" \
       --add-flags "-Dcryptomator.ipcSocketPath='@{userhome}/.config/Cryptomator/ipc.socket'" \
       --add-flags "-Dcryptomator.mountPointsDir='@{userhome}/.local/share/Cryptomator/mnt'" \
       --add-flags "-Dcryptomator.showTrayIcon=true" \
-      --add-flags "-Dcryptomator.buildNumber='nix-${finalAttrs.src.rev}'" \
+      --add-flags "-Dcryptomator.buildNumber='nix'" \
       --add-flags "-Dcryptomator.appVersion='${finalAttrs.version}'" \
       --add-flags "-Djava.net.useSystemProxies=true" \
-      --add-flags "-Xss20m" \
+      --add-flags "-Xss5m" \
       --add-flags "-XX:-UseBASE64Intrinsics" \
-      --add-flags "-Xmx512m" \
+      --add-flags "-Xmx256m" \
       --add-flags "-Dcryptomator.disableUpdateCheck=true" \
       --add-flags "-Dcryptomator.integrationsLinux.trayIconsDir='$out/share/icons/hicolor/symbolic/apps'" \
+      --add-flags "-Dcryptomator.integrationsLinux.autoStartCmd='cryptomator'" \
+      --add-flags "-Dcryptomator.networking.truststore.p12Path='/etc/cryptomator/certs.p12'" \
+      --add-flags "-Dcryptomator.hub.enableTrustOnFirstUse=true" \
       --add-flags "--module org.cryptomator.desktop/org.cryptomator.launcher.Cryptomator" \
       --prefix PATH : "${
         lib.makeBinPath [
