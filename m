From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: support darwin
Date: Fri, 18 Dec 2026 02:32:57 +0000
Message-ID: <604033.patch.e6ebe920e575@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/e6ebe920e57525800563199d5dd02d595f9d7e4b
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 45 ++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f7e5562abb1c..601c55ea9e8f 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -3,7 +3,8 @@
   python3Packages,
   fetchPypi,
   gobject-introspection,
-  mpv,
+  mpv-unwrapped,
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
@@ -65,14 +70,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--suffix"
     "PATH"
     ":"
-    (lib.makeBinPath [ mpv ])
+    (lib.makeBinPath [ mpv-unwrapped ])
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
