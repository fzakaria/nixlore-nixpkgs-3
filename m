From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qmplay2: use yt-dlp from nixpkgs, disable auto-updates and enable QML
Date: Sun, 02 Aug 2026 19:02:54 +0000
Message-ID: <548515.patch.86393f78a0cb@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515/commits/86393f78a0cb01a070ea61ede15a727368cf7d9f
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 2cfc80016ca9..5598610829ec 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -8,6 +8,7 @@
   fribidi,
   game-music-emu,
   libxdmcp,
+  libx11,
   libxv,
   libass,
   libcddb,
@@ -33,6 +34,7 @@
   libvorbis,
   pipewire,
   rubberband,
+  yt-dlp,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -53,6 +55,22 @@ stdenv.mkDerivation (finalAttrs: {
     cp -va ${sources.qmvk.src}/* qmvk/
     chmod --recursive 744 qmvk
     popd
+
+    # Use yt-dlp in nixpkgs
+    substituteInPlace src/qmplay2/YouTubeDL.cpp \
+      --replace-fail 'QMPlay2Core.getSettingsDir() + getYtDlpFileName()' \
+                      '"${lib.getExe yt-dlp}"' \
+      --replace-fail 'if (!getCustomFilePath().isEmpty())' \
+                      'if (true) // nix managed' \
+      --replace-fail 'tr("\"youtube-dl\" has been successfully updated!")' \
+                      'tr("\"yt-dlp\" is managed by your package manager, please update your system")' \
+      --replace-fail 'if (QMPlay2Core.getSettings().getBool("YtDl/DontAutoUpdate"))' \
+                      'if (true) // nix managed'
+
+    substituteInPlace src/gui/MainWidget.cpp \
+      --replace-fail \
+        'if (settings.getBool("AutoUpdates"))' \
+        'if (false) // nix disabled, updates are managed by nixpkgs'
   '';
 
   nativeBuildInputs = [
@@ -71,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     game-music-emu
     libxdmcp
     libxv
+    libx11
     libass
     libcddb
     libcdio
@@ -94,11 +113,13 @@ stdenv.mkDerivation (finalAttrs: {
     rubberband
     qt6.qt5compat
     qt6.qtbase
+    qt6.qtdeclarative
     qt6.qtsvg
     qt6.qttools
   ]
   ++ lib.optionals (qtVersion == "5") [
     qt5.qtbase
+    qt5.qtdeclarative
     qt5.qttools
   ];
 
