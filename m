From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] cryptomator: drop unnecessary jdk injection
Date: Sat, 19 Dec 2026 17:10:46 +0000
Message-ID: <604730.patch.dcd6eb759771@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/dcd6eb759771dd9c8177d8a89ce30deecc203e72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f7fcbe4a8edd210453d094ff097bc25534eb26b2)
---
 pkgs/by-name/cr/cryptomator/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index cc33510abe82..782de0545245 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -93,20 +93,14 @@ maven.buildMavenPackage (finalAttrs: {
       --add-flags "-Dcryptomator.networking.truststore.p12Path='/etc/cryptomator/certs.p12'" \
       --add-flags "-Dcryptomator.hub.enableTrustOnFirstUse=true" \
       --add-flags "--module org.cryptomator.desktop/org.cryptomator.launcher.Cryptomator" \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          jdk
-          glib
-        ]
-      }" \
+      --prefix PATH : "${lib.makeBinPath [ glib ]}" \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           fuse3
           libayatana-appindicator
           freetype
         ]
-      }" \
-      --set JAVA_HOME "${jdk.home}"
+      }"
   '';
 
   passthru.updateScript = nix-update-script { };
