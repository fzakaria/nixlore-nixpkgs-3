From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: support darwin
Date: Fri, 18 Dec 2026 02:32:57 +0000
Message-ID: <604033.patch.191c899a4244@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/191c899a4244b52c16ccd012aaf2b4428d9dc3dd
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rishab Garg <mail@rishab-garg.de>

Apply suggestion from @connor-grady

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>

Apply suggestion from @connor-grady

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>

Apply suggestion from @connor-grady

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>

Apply suggestion from @connor-grady

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>

Apply suggestion from @connor-grady

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 .../darwin-posix-config.patch                 | 12 ++++++
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 42 +++++++++++--------
 2 files changed, 36 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/je/jellyfin-mpv-shim/darwin-posix-config.patch

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/darwin-posix-config.patch b/pkgs/by-name/je/jellyfin-mpv-shim/darwin-posix-config.patch
new file mode 100644
index 000000000000..a98cbc533d1c
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/darwin-posix-config.patch
@@ -0,0 +1,12 @@
+--- a/jellyfin_mpv_shim/conffile.py
++++ b/jellyfin_mpv_shim/conffile.py
+@@ -31,9 +31,4 @@
+     ("cygwin", posix),
+-    (
+-        "darwin",
+-        lambda app: os.path.join(
+-            "/Users", username, "Library/Application Support", app
+-        ),
+-    ),
++    ("darwin", posix),
+ )
diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f7e5562abb1c..eb115fb22dea 100644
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
@@ -28,20 +29,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
 
-    # systray dependency
-    pystray
+      python-mpv-jsonipc
+      requests
 
-    # discord rich presence dependency
-    pypresence
-  ];
+      # systray dependency
+      pystray
+
+      # discord rich presence dependency
+      pypresence
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pygobject3
+    ];
 
   postPatch = ''
     substituteInPlace jellyfin_mpv_shim/conf.py \
@@ -52,7 +58,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail '"python-mpv>=' '"mpv>='
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 -t "$out"/share/applications jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.desktop
     install -Dm644 -t "$out"/share/metainfo jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.appdata.xml
     for s in 16 32 48 64 128 256; do
@@ -69,10 +75,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   # needed for pystray to access appindicator using GI
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
-  dontWrapGApps = true;
+  dontWrapGApps = stdenv.hostPlatform.isLinux;
 
   pythonImportsCheck = [ "jellyfin_mpv_shim" ];
 
@@ -104,6 +110,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jojosch
     ];
     mainProgram = "jellyfin-mpv-shim";
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; darwin ++ linux;
   };
 })
