From: "Christopher Schnick" <crschnick@xpipe.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpipe: 24.15 -> 25.2
Date: Sun, 13 Dec 2026 04:48:58 +0000
Message-ID: <601676.patch.5a0afddf83b4@nixpkgs.nixlore.dev>
In-Reply-To: <601676@nixpkgs.nixlore.dev>
References: <601676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601676/commits/5a0afddf83b4aa9af2365eccfc4da6f1cbab4f49
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpipe/package.nix | 63 ++++++++++++++++++-------------
 1 file changed, 36 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index df77d98078ab..82117c4e130c 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -1,7 +1,7 @@
 {
   stdenvNoCC,
   lib,
-  fetchzip,
+  fetchurl,
   makeDesktopItem,
   autoPatchelfHook,
   zlib,
@@ -23,7 +23,8 @@
   libxtst,
   libxxf86vm,
   util-linux,
-  socat,
+  xdg-utils,
+  hicolor-icon-theme,
 }:
 
 let
@@ -39,18 +40,29 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-L1dGNayHfzbdJ2IaHbd/wUdDo10MyYqYdTBT4gupqUk=";
+      x86_64-linux = "sha256-4BlBjH6diBP2/IwC3DBDR0Pm+6OXp4QVExJz+Fuxmvg=";
     }
     .${system} or throwSystem;
 
   displayname = "XPipe";
 
+  extraPath = lib.makeBinPath [
+    util-linux
+    xdg-utils
+  ];
+
+  libraryPath = lib.makeLibraryPath [
+    fontconfig
+    gtk3
+    udev
+  ];
+
 in
 stdenvNoCC.mkDerivation rec {
   pname = "xpipe";
-  version = "24.15";
+  version = "25.2";
 
-  src = fetchzip {
+  src = fetchurl {
     url = "https://github.com/xpipe-io/xpipe/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
     inherit hash;
   };
@@ -60,6 +72,9 @@ stdenvNoCC.mkDerivation rec {
     makeShellWrapper
   ];
 
+  dontConfigure = true;
+  dontBuild = true;
+
   # Ignore libavformat dependencies as we don't need them
   autoPatchelfIgnoreMissingDeps = true;
 
@@ -71,7 +86,6 @@ stdenvNoCC.mkDerivation rec {
     gtk3
     alsa-lib
     libx11
-    libx11
     libxext
     libxdamage
     libxfixes
@@ -83,7 +97,8 @@ stdenvNoCC.mkDerivation rec {
     libxtst
     libxxf86vm
     util-linux
-    socat
+    xdg-utils
+    hicolor-icon-theme
   ];
 
   desktopItem = makeDesktopItem {
@@ -94,6 +109,12 @@ stdenvNoCC.mkDerivation rec {
     genericName = "Shell connection hub";
     icon = "/opt/${pname}/logo.png";
     name = displayname;
+    mimeTypes = [
+      "x-scheme-handler/xpipe"
+      "x-scheme-handler/ssh"
+      "x-scheme-handler/sftp"
+      "x-scheme-handler/s3"
+    ];
   };
 
   installPhase = ''
@@ -109,34 +130,22 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p "$out/share/applications"
     cp -r "${desktopItem}/share/applications/" "$out/share/"
 
-    substituteInPlace "$out/share/applications/${displayname}.desktop" --replace "Exec=" "Exec=$out"
-    substituteInPlace "$out/share/applications/${displayname}.desktop" --replace "Icon=" "Icon=$out"
+    substituteInPlace "$out/share/applications/${displayname}.desktop" --replace-fail "Exec=" "Exec=$out"
+    substituteInPlace "$out/share/applications/${displayname}.desktop" --replace-fail "Icon=" "Icon=$out"
 
     mv "$out/opt/$pkg/bin/xpiped" "$out/opt/$pkg/bin/xpiped_raw"
     mv "$out/opt/$pkg/lib/app/xpiped.cfg" "$out/opt/$pkg/lib/app/xpiped_raw.cfg"
     mv "$out/opt/$pkg/scripts/xpiped_debug.sh" "$out/opt/$pkg/scripts/xpiped_debug_raw.sh"
 
     makeShellWrapper "$out/opt/$pkg/bin/xpiped_raw" "$out/opt/$pkg/bin/xpiped" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          fontconfig
-          gtk3
-          udev
-          util-linux
-          socat
-        ]
-      }"
+      --prefix LD_LIBRARY_PATH : "${libraryPath}" \
+      --prefix PATH : "${extraPath}" \
+      --set XPIPE_EXTRA_PATH "${extraPath}"
 
     makeShellWrapper "$out/opt/$pkg/scripts/xpiped_debug_raw.sh" "$out/opt/$pkg/scripts/xpiped_debug.sh" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          fontconfig
-          gtk3
-          udev
-          util-linux
-          socat
-        ]
-      }"
+      --prefix LD_LIBRARY_PATH : "${libraryPath}" \
+      --prefix PATH : "${extraPath}" \
+      --set XPIPE_EXTRA_PATH "${extraPath}"
 
     runHook postInstall
   '';
