From: "Andy Zhang" <zh4ng@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.3.352 -> 4.3.418
Date: Wed, 16 Dec 2026 01:18:29 +0000
Message-ID: <603019.patch.a67e33fd6f3b@nixpkgs.nixlore.dev>
In-Reply-To: <603019@nixpkgs.nixlore.dev>
References: <603019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603019/commits/a67e33fd6f3bbe64ce815f67a1030b6725aa12b2
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix broken build by updating AutoUpdater filename
---
 pkgs/by-name/be/beeper/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 2a9d92e52a7c..20986844bac5 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -14,23 +14,23 @@
 }:
 let
   pname = "beeper";
-  version = "4.3.352";
+  version = "4.3.418";
 
   inherit (stdenv.hostPlatform) system;
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-      hash = "sha256-tkL4PXCNTknEpdHnSdhsXlzO141tC31ak3yX66dV4Eg=";
+      hash = "sha256-OCjaU7srw9n8MkPP5+Jmzg45DewrYYPlT2jE5cbJEjY=";
     };
     aarch64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64.AppImage";
-      hash = "sha256-O6ZTCfkL1dTvv0E1v1rtQT+6jLpK6Lerr77v+DB4gno=";
+      hash = "sha256-RDHLKhe9XzObmejadI00qrcRSu1qrZt7qtiDo5MakHw=";
     };
     aarch64-darwin = fetchurl {
       # Zip unpacks cleanly with unzip; the download API redirects to a .dmg.
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64-mac.zip";
-      hash = "sha256-+ojDim7K9AsyCzcogOvtLLr9mn/5e+We+pW7Po5AJSQ=";
+      hash = "sha256-gXcSELrslw8iNbqg62VX6/BgdwJ3MbojDOn5JayFcuA=";
     };
   };
 
@@ -98,7 +98,7 @@ let
           echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
 
           # Disable (no-op) updater setup and checks without removing the methods
-          updateEntryFilename=$appRoot/build/main/main-entry-*.mjs
+          updateEntryFilename=$appRoot/build/main/AutoUpdater-*.mjs
           for method in 'async checkForUpdates' 'async runCheck' scheduleNextAutomaticCheck; do
             signature="$method\([^)]*\)\{"
             [ "$(grep -oE "$signature" $updateEntryFilename | wc -l)" -eq 1 ] \
@@ -106,7 +106,7 @@ let
             sed -i -E "s/$signature/&return;/" $updateEntryFilename
           done
 
-          signature='(register\([^)]*\)\{)([^{}]*\.on\("error",this\.onError\))'
+          signature='(register\([^)]*\)\{)([^{}]*\.on\(`error`,this\.onError\))'
           [ "$(grep -oE "$signature" $updateEntryFilename | wc -l)" -eq 1 ] \
             || (echo "Expected one updater register method" >&2; exit 1)
           sed -i -E "s/$signature/\1return;\2/" $updateEntryFilename
