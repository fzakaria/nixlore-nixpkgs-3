From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] heroic-unwrapped: disable update check
Date: Thu, 26 Nov 2026 01:45:02 +0000
Message-ID: <593389.patch.ddcbb3c54837@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389/commits/ddcbb3c548370e45a6ceb6fb5151f9ceb3642f89
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014502.dvXqyRNesA0s2x0VK0mZqKa8OIPBNf3XMNB2MwvUBGs@z>

---
 .../disable-update-check.patch                | 42 +++++++++++++++++++
 pkgs/by-name/he/heroic-unwrapped/package.nix  |  7 ++--
 2 files changed, 45 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/he/heroic-unwrapped/disable-update-check.patch

diff --git a/pkgs/by-name/he/heroic-unwrapped/disable-update-check.patch b/pkgs/by-name/he/heroic-unwrapped/disable-update-check.patch
new file mode 100644
index 000000000000..a6775df39084
--- /dev/null
+++ b/pkgs/by-name/he/heroic-unwrapped/disable-update-check.patch
@@ -0,0 +1,42 @@
+diff --git a/src/backend/config.ts b/src/backend/config.ts
+--- a/src/backend/config.ts
++++ b/src/backend/config.ts
+@@ -387,7 +387,7 @@ class GlobalConfigV0 extends GlobalConfig {
+       autoInstallDxvkNvapi: isLinux,
+       addSteamShortcuts: false,
+       preferSystemLibs: false,
+-      checkForUpdatesOnStartup: !isFlatpak,
++      checkForUpdatesOnStartup: false,
+       autoUpdateGames: false,
+       backupSaves: true,
+       maxSaveBackupSize: 1,
+diff --git a/src/backend/main.ts b/src/backend/main.ts
+--- a/src/backend/main.ts
++++ b/src/backend/main.ts
+@@ -275,7 +275,7 @@ async function initializeWindow(): Promise<BrowserWindow> {
+       join(publicDir, 'index.html'),
+       startHash ? { hash: startHash } : undefined
+     )
+-    if (globalConf.checkForUpdatesOnStartup) {
++    if (false) {
+       autoUpdater.checkForUpdates()
+     }
+   }
+@@ -745,15 +745,10 @@ addHandler('getGameSdl', async (event, appName) =>
+   libraryManagerMap['legendary'].getGameSdl(appName)
+ )
+ 
+-addHandler('showUpdateSetting', () => !isFlatpak)
++addHandler('showUpdateSetting', () => false)
+ 
+ addHandler('getLatestReleases', async () => {
+-  const { checkForUpdatesOnStartup } = GlobalConfig.get().getSettings()
+-  if (checkForUpdatesOnStartup) {
+-    return getLatestReleases()
+-  } else {
+-    return []
+-  }
++  return []
+ })
+ 
+ addHandler('getCurrentChangelog', async () => {
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index a29fd0142138..c6caf04b5d87 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
     ./fix-non-steam-shortcuts.patch
     ./fix-notification-name.patch
+    ./disable-update-check.patch
   ];
 
   postPatch = ''
@@ -161,6 +162,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -t ${helpersDir}/x64/win32 \
       ${comet-gog.dummy-service}/GalaxyCommunication.exe \
       ${epic-integration}/EpicGamesLauncher.exe
+
+    makeWrapper ${lib.getExe electron} $out/bin/heroic "''${makeWrapperArgs[@]}"
   '';
 
   makeWrapperArgs = [
@@ -181,10 +184,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.makeBinPath [ umu-launcher ])
   ];
 
-  postFixup = ''
-    makeWrapper ${lib.getExe electron} $out/bin/heroic "''${makeWrapperArgs[@]}"
-  '';
-
   passthru = {
     inherit epic-integration;
     updateScript = nix-update-script { };
