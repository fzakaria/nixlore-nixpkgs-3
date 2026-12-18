From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] jellyfin-mpv-shim: support darwin
Date: Fri, 18 Dec 2026 02:32:57 +0000
Message-ID: <604033.patch.8b60ea741709@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/8b60ea741709c8967ea8250ecaa45cbab4860889
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218023257.7vfCvg9PODmiSEJpFWEYqer7lFNKkjGwKwp_FVeqEAI@z>

Signed-off-by: Rishab Garg <mail@rishab-garg.de>
---
 .../darwin-posix-config.patch                 | 12 +++++
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 54 ++++++++++++-------
 2 files changed, 48 insertions(+), 18 deletions(-)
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
index f7e5562abb1c..62a4f13d6976 100644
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
@@ -18,30 +19,46 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-GAdTaLM+Lb0RKcAzdlU3c9aEttv9533M7dyvQAbKezk=";
   };
 
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # upstream hardcodes "/Users/<user>/Library/Application Support" as the
+    # config dir on darwin, ignoring $XDG_CONFIG_HOME; use the same XDG
+    # directory as the Linux build
+    ./darwin-posix-config.patch
   ];
 
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook3
+    ]
+    ++ [
+      gobject-introspection
+    ];
+
   build-system = with python3Packages; [ setuptools ];
 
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
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pygobject3
+    ]
+    ++ [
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
+    ];
 
   postPatch = ''
     substituteInPlace jellyfin_mpv_shim/conf.py \
@@ -52,7 +69,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail '"python-mpv>=' '"mpv>='
   '';
 
-  postInstall = ''
+  # Install all the icons for the desktop item
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 -t "$out"/share/applications jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.desktop
     install -Dm644 -t "$out"/share/metainfo jellyfin_mpv_shim/integration/com.github.iwalton3.jellyfin-mpv-shim.appdata.xml
     for s in 16 32 48 64 128 256; do
@@ -69,7 +87,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   # needed for pystray to access appindicator using GI
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
   dontWrapGApps = true;
@@ -104,6 +122,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jojosch
     ];
     mainProgram = "jellyfin-mpv-shim";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
