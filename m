From: "Anirudh-K96" <anirudh.kosgi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitchord: init at 1.12
Date: Tue, 22 Dec 2026 18:23:33 +0000
Message-ID: <606053.patch.f35e500fac45@nixpkgs.nixlore.dev>
In-Reply-To: <606053@nixpkgs.nixlore.dev>
References: <606053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606053/commits/f35e500fac452ea6ad221399f41087ecd217a5ae
X-GitHub-Login: Anirudh-K96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222182333.iGV80YGwikz2WAURQESyml0-PvpLEOTGX0MgpbPhNI0@z>

Assisted-by: opencode (DeepSeek V4.1 Flash)
Assisted-by: Claude (Claude Sonnet 5.6)
---
 .../by-name/bi/bitchord/disable-updates.patch |  70 ++++++++++++
 pkgs/by-name/bi/bitchord/package.nix          | 105 ++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitchord/disable-updates.patch
 create mode 100644 pkgs/by-name/bi/bitchord/package.nix

diff --git a/pkgs/by-name/bi/bitchord/disable-updates.patch b/pkgs/by-name/bi/bitchord/disable-updates.patch
new file mode 100644
index 000000000000..d3a0d95d1b63
--- /dev/null
+++ b/pkgs/by-name/bi/bitchord/disable-updates.patch
@@ -0,0 +1,70 @@
+--- a/desktop/src/updates.ts
++++ b/desktop/src/updates.ts
+@@ -6,7 +6,7 @@
+ import { once } from 'node:events';
+ import { join } from 'node:path';
+ import { openExternally } from './windows';
+-import { LATEST_RELEASE_API, RELEASES_PAGE, readRelease, tagNamesVersion, UPDATE_REPO, type AvailableUpdate, type InstallKind } from './updateRelease';
++import { RELEASES_PAGE, tagNamesVersion, UPDATE_REPO, type AvailableUpdate, type InstallKind } from './updateRelease';
+ 
+ /**
+  * Software updates, as the Android app does them (AppUpdateChecker): the
+@@ -40,8 +40,6 @@
+ 
+ type FromPage = (event: { sender: Electron.WebContents; senderFrame?: Electron.WebFrameMain | null }) => boolean;
+ 
+-const FIRST_CHECK_DELAY_MS = 10_000;
+-const CHECK_INTERVAL_MS = 6 * 60 * 60 * 1000;
+ const PROGRESS_INTERVAL_MS = 150;
+ 
+ const installKind: InstallKind =
+@@ -51,7 +49,6 @@
+ let download: UpdateDownload = { state: 'idle' };
+ let readyFile: string | null = null;
+ let abort: AbortController | null = null;
+-let checking: Promise<void> | null = null;
+ let push: (snapshot: UpdateSnapshot) => void = () => {};
+ 
+ const updatesDir = () => join(app.getPath('userData'), 'updates');
+@@ -107,32 +104,8 @@
+   push(snapshot());
+ }
+ 
+-/** Asks GitHub for the latest release; a failed check changes nothing and the next one tries again. */
+-export function checkForUpdate(): Promise<void> {
+-  checking ??= (async () => {
+-    try {
+-      const response = await net.fetch(LATEST_RELEASE_API, {
+-        headers: { Accept: 'application/vnd.github+json', 'X-GitHub-Api-Version': '2022-11-28' },
+-        cache: 'no-store',
+-      });
+-      // 404: the repository has no release yet.
+-      if (!response.ok) return;
+-      const next = readRelease(await response.json(), app.getVersion(), installKind, process.arch);
+-      if (next?.version === available?.version && next?.asset?.url === available?.asset?.url) return;
+-      // A newer release than the one being downloaded, or none at all any more.
+-      if (download.state !== 'idle') cancelDownload();
+-      readyFile = null;
+-      available = next;
+-      download = { state: 'idle' };
+-      push(snapshot());
+-    } catch {
+-      // Offline or rate-limited: try again at the next check.
+-    } finally {
+-      checking = null;
+-    }
+-  })();
+-  return checking;
+-}
++/** Updates are managed by the package manager; update checks are disabled. */
++export async function checkForUpdate(): Promise<void> {}
+ 
+ /** Leftovers from an earlier session: a finished installer is only ever offered by the session that downloaded it. */
+ function clearUpdatesDir(): void {
+@@ -279,6 +252,4 @@
+   } catch {
+     // A file still held open; it's replaced by the next download.
+   }
+-  setTimeout(() => void checkForUpdate(), FIRST_CHECK_DELAY_MS);
+-  setInterval(() => void checkForUpdate(), CHECK_INTERVAL_MS).unref();
+ }
diff --git a/pkgs/by-name/bi/bitchord/package.nix b/pkgs/by-name/bi/bitchord/package.nix
new file mode 100644
index 000000000000..149ad7f96252
--- /dev/null
+++ b/pkgs/by-name/bi/bitchord/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_12,
+  nodejs,
+  electron_45,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bitchord";
+  version = "1.12";
+
+  src = fetchFromGitHub {
+    owner = "TeamBitChord";
+    repo = "BitChord-PC";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gdh6U7gO/mHJ05C9WQ6Fn1swaFSr+WRfgfOPMRza0bY=";
+  };
+
+  patches = [ ./disable-updates.patch ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-0U7WsUVjBnSdfrWZ72YftnrWmkejjN3gfUR8hA9Gwz8=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_12
+    pnpmConfigHook
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    # placeholder: the build fails if unset
+    VITE_PARTY_SERVER_URL = "https://party.example.com";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm --filter @bitchord/desktop build:app
+    cp -r ${electron_45.dist} electron-dist
+    chmod -R u+w electron-dist
+    cd desktop
+    pnpm exec electron-builder --dir \
+      -c.electronDist=../electron-dist \
+      -c.electronVersion=${electron_45.version}
+    cd ..
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/bitchord
+    cp -r desktop/release/linux-unpacked/resources $out/share/bitchord/
+    install -Dm644 desktop/build/icon.png $out/share/pixmaps/bitchord.png
+    makeWrapper ${lib.getExe electron_45} $out/bin/bitchord \
+      --add-flags $out/share/bitchord/resources/app.asar \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --inherit-argv0
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "bitchord";
+      desktopName = "BitChord";
+      exec = "bitchord";
+      icon = "bitchord";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Player"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "YouTube Music client";
+    longDescription = ''
+      Built from source without upstream's private server URLs, so Listen
+      Together and addons requiring BitChord authentication do not work.
+    '';
+    homepage = "https://github.com/TeamBitChord/BitChord-PC";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "bitchord";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.Anirudh-K96 ];
+  };
+})
