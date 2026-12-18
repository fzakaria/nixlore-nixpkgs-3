From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin-mpv-shim: support darwin
Date: Fri, 18 Dec 2026 02:32:57 +0000
Message-ID: <604033.patch.592ed890eb0f@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/592ed890eb0fdd0db3157678b1e819832acdcb6a
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218023257.m-_402dAL-QhQyoGqwMtav7wyaHwroyNdptykFVfyPM@z>

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 41 +++++++++++--------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f7e5562abb1c..63b8a74bffa5 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   gobject-introspection,
   mpv,
+  stdenv,
   wrapGAppsHook3,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -18,9 +19,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-GAdTaLM+Lb0RKcAzdlU3c9aEttv9533M7dyvQAbKezk=";
   };
 
-  nativeBuildInputs = [
-    wrapGAppsHook3
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gobject-introspection
+    wrapGAppsHook3
   ];
 
   build-system = with python3Packages; [ setuptools ];
@@ -28,20 +29,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # only pinned for its CA bundle
   pythonRemoveDeps = [ "certifi" ];
 
-  dependencies = with python3Packages; [
-    jellyfin-apiclient-python
-    python3Packages.mpv
-    pillow
-    pygobject3
-    python-mpv-jsonipc
-    requests
+  dependencies =
+    with python3Packages;
+    [
+      jellyfin-apiclient-python
+      python3Packages.mpv
+      pillow
+      python-mpv-jsonipc
+      requests
 
-    # systray dependency
-    pystray
+      # systray dependency
+      pystray
 
-    # discord rich presence dependency
-    pypresence
-  ];
+      # discord rich presence dependency
+      pypresence
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pygobject3
+    ];
 
   postPatch = ''
     substituteInPlace jellyfin_mpv_shim/conf.py \
@@ -52,7 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail '"python-mpv>=' '"mpv>='
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 -t "$out"/share/applications jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.desktop
     install -Dm644 -t "$out"/share/metainfo jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.appdata.xml
     for s in 16 32 48 64 128 256; do
@@ -69,10 +74,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   # needed for pystray to access appindicator using GI
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
-  dontWrapGApps = true;
+  dontWrapGApps = stdenv.hostPlatform.isLinux;
 
   pythonImportsCheck = [ "jellyfin_mpv_shim" ];
 
@@ -104,6 +109,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jojosch
     ];
     mainProgram = "jellyfin-mpv-shim";
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; darwin ++ linux;
   };
 })
