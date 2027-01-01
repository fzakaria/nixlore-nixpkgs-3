From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: support darwin
Date: Fri, 01 Jan 2027 04:55:56 +0000
Message-ID: <610051.patch.b37a73f57e76@nixpkgs.nixlore.dev>
In-Reply-To: <610051@nixpkgs.nixlore.dev>
References: <610051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610051/commits/b37a73f57e762a6a41d160780ddd02d9315f54c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
(cherry picked from commit df15fd0d4231eff5511ec6d517849fdcdf999226)
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 41 +++++++++++--------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index 38ced4556577..601c55ea9e8f 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   gobject-introspection,
   mpv-unwrapped,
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
