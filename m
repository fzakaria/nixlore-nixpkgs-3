From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linkwarden: add aarch64-linux support
Date: Mon, 21 Dec 2026 13:05:06 +0000
Message-ID: <605521.patch.019f6318fc48@nixpkgs.nixlore.dev>
In-Reply-To: <605521@nixpkgs.nixlore.dev>
References: <605521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605521/commits/019f6318fc4826d7c2977cd37113ec0f17b81562
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221130506.b0MrpZRMcpO_hfWjYrjvKJmE1yBMV5NDsJL_X2tGFFc@z>

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 pkgs/by-name/li/linkwarden/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index c1f100524e07..6a8511bc694b 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -50,7 +50,7 @@ let
   };
 
   # Playwright's upstream chromium-headless-shell zips use different directory
-  # names per architecture (chrome-headless-shell-linux64 vs chrome-linux).
+  # names per architecture (chrome-headless-shell-linux64 vs chrome-headless-shell-linux-arm64).
   chrome =
     let
       browsers = playwright-driver.selectBrowsers {
@@ -63,6 +63,7 @@ let
       chromeDir =
         {
           x86_64-linux = "chrome-headless-shell-linux64";
+          aarch64-linux = "chrome-headless-shell-linux-arm64";
         }
         .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
     in
@@ -170,7 +171,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rm -rf node_modules/bcrypt node_modules/@next/swc-* node_modules/lightningcss* node_modules/react-native* node_modules/@react-native* \
       node_modules/expo* node_modules/@expo node_modules/.bin/!(next|tsx) node_modules/zeego/node_modules/.bin node_modules/@react-navigation/native* \
       node_modules/@react-navigation/*/node_modules/.bin node_modules/@native-html node_modules/jest-expo node_modules/@jsamr/react-native-li \
-      node_modules/lucide-react-native node_modules/@esbuild/!(linux-x64)
+      node_modules/lucide-react-native node_modules/@esbuild/!(${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch})
     shopt -u extglob
 
     ln -s ${bcrypt}/lib/node_modules/bcrypt node_modules/
@@ -227,7 +228,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://linkwarden.app/";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ jvanbruegge ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "linkwarden";
   };
 
