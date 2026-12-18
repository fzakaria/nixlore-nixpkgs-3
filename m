From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.25 -> 3.3.28
Date: Fri, 18 Dec 2026 20:07:26 +0000
Message-ID: <604377.patch.0d33f57a49b9@nixpkgs.nixlore.dev>
In-Reply-To: <604377@nixpkgs.nixlore.dev>
References: <604377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604377/commits/0d33f57a49b91ad377e912e740d34e7f0703fcc1
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../et/etherpad-lite/dont-fail-on-plugins-json.patch   | 10 +++++-----
 pkgs/by-name/et/etherpad-lite/package.nix              |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/dont-fail-on-plugins-json.patch b/pkgs/by-name/et/etherpad-lite/dont-fail-on-plugins-json.patch
index f7197f024ffe..71fa7f5bc5fd 100644
--- a/pkgs/by-name/et/etherpad-lite/dont-fail-on-plugins-json.patch
+++ b/pkgs/by-name/et/etherpad-lite/dont-fail-on-plugins-json.patch
@@ -1,11 +1,11 @@
 diff --git a/src/static/js/pluginfw/installer.ts b/src/static/js/pluginfw/installer.ts
-index c605378e1..27e3e487b 100644
+index 80e614057..555cfcf64 100644
 --- a/src/static/js/pluginfw/installer.ts
 +++ b/src/static/js/pluginfw/installer.ts
-@@ -83,7 +83,13 @@ export const checkForMigration = async () => {
-   try {
-     await fs.access(installedPluginsPath, fs.constants.F_OK);
-   } catch (err) {
+@@ -118,7 +118,13 @@ export const checkForMigration = async () => {
+   await linkInstaller.init()
+ 
+   if (await readInstalledPlugins() === null) {
 -    await migratePluginsFromNodeModules();
 +    logger.info(`${installedPluginsPath} not found, creating using current node modules`);
 +    try {
diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index f252248459ee..41e05bc6418e 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.25";
+  version = "3.3.28";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VDRzSEuKCqL7eFWFzOhPEtSD0lrwMYPi/JO4Hao7jro=";
+    hash = "sha256-0OqvtrwmobTVw2q7gAYE1yvbaosPtg9kYRub9HLWKV8=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-rP0CwaUetRhw6Eel74xlv0c2wDf1wuEFyomPIbMjzxU=";
+    hash = "sha256-CUa7I7R1DZPSrnOJX6HbkZ92V+TPwi69oNuRoysjRUA=";
   };
 
   nativeBuildInputs = [
