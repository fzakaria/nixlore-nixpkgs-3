From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kime: improve packaging
Date: Fri, 18 Dec 2026 17:08:48 +0000
Message-ID: <604309.patch.ef8d5d478fae@nixpkgs.nixlore.dev>
In-Reply-To: <604309@nixpkgs.nixlore.dev>
References: <604309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604309/commits/ef8d5d478fae49c22d7494e44e74167854d37750
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Remove unused dependencies
* Add wrappers and substitutions

Assisted-by: Codex GPT-6.3-Astra <codex@openai.com>
---
 pkgs/by-name/ki/kime/package.nix | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index f2af6c2b68a2..76722ca70029 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -12,6 +12,7 @@
   makeWrapper,
   libGL,
   libx11,
+  libxcb,
   libxcursor,
   libxi,
   libxrandr,
@@ -19,11 +20,7 @@
   wayland,
   withWayland ? true,
   withIndicator ? true,
-  dbus,
-  libdbusmenu,
   withXim ? true,
-  libxcb,
-  cairo,
   withGtk3 ? true,
   gtk3,
   withGtk4 ? true,
@@ -59,11 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # Replace autostart path
   postPatch = ''
-    substituteInPlace res/kime.desktop res/kime-xdg-autostart \
-      --replace-warn "/usr/bin/kime" "kime"
-
+    substituteInPlace res/kime.desktop \
+      --replace-fail "/usr/bin/kime-xdg-autostart" "$out/bin/kime-xdg-autostart"
+    substituteInPlace res/kime-xdg-autostart \
+      --replace-fail "/usr/bin/kime" "$out/bin/kime"
   '';
 
   dontWrapQtApps = true;
@@ -102,13 +99,17 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  # The egui candidate window loads its display and OpenGL libraries at runtime.
   postFixup = ''
+    # The daemon looks up its modules by name.
+    wrapProgram "$out/bin/kime" --prefix PATH : "$out/bin"
+
+    # The candidate window and kime-wayland load their display libraries at runtime.
     wrapProgram "$out/bin/kime-candidate-window" \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libGL
           libx11
+          libxcb
           libxcursor
           libxi
           libxrandr
@@ -116,6 +117,10 @@ stdenv.mkDerivation (finalAttrs: {
           wayland
         ]
       }"
+  ''
+  + lib.optionalString withWayland ''
+    wrapProgram "$out/bin/kime-wayland" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
 
   doInstallCheck = true;
@@ -132,14 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     wayland
   ]
-  ++ lib.optionals withIndicator [
-    dbus
-    libdbusmenu
-  ]
-  ++ lib.optionals withXim [
-    libxcb
-    cairo
-  ]
   ++ lib.optionals withGtk3 [ gtk3 ]
   ++ lib.optionals withGtk4 [ gtk4 ]
   ++ lib.optionals withQt5 [ qt5.qtbase ]
