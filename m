From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] desktopFileHook: rename in patchDesktopFileExecHook
Date: Tue, 03 Sep 2019 23:23:06 +0000
Message-ID: <68035.patch.9c70182a6887@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035/commits/9c70182a6887ce9d7ad7ffb785d754699bc80cee
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/klystrack/default.nix |  4 +-
 pkgs/applications/kde/spectacle.nix           |  4 +-
 pkgs/applications/misc/barrier/default.nix    |  4 +-
 pkgs/applications/misc/ding/default.nix       |  4 +-
 pkgs/applications/misc/redshift/default.nix   |  4 +-
 .../setup-hooks/desktop-files.sh              | 57 -------------------
 .../setup-hooks/patch-desktop-file-exec.sh    | 57 +++++++++++++++++++
 pkgs/desktops/deepin/deepin-wm/default.nix    |  4 +-
 pkgs/top-level/all-packages.nix               |  4 +-
 9 files changed, 71 insertions(+), 71 deletions(-)
 delete mode 100755 pkgs/build-support/setup-hooks/desktop-files.sh
 create mode 100755 pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh

diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
index 99e0a3fe0897..4593fb43b96b 100644
--- a/pkgs/applications/audio/klystrack/default.nix
+++ b/pkgs/applications/audio/klystrack/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, fetchpatch
 , SDL2, SDL2_image
-, pkgconfig, desktopFileHook
+, pkgconfig, patchDesktopFileExecHook
 }:
 
 stdenv.mkDerivation rec {
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     SDL2 SDL2_image
   ];
-  nativeBuildInputs = [ pkgconfig desktopFileHook ];
+  nativeBuildInputs = [ pkgconfig patchDesktopFileExecHook ];
 
   patches = [
     (fetchpatch {
diff --git a/pkgs/applications/kde/spectacle.nix b/pkgs/applications/kde/spectacle.nix
index df004ab8933c..03e69d4b1bb6 100644
--- a/pkgs/applications/kde/spectacle.nix
+++ b/pkgs/applications/kde/spectacle.nix
@@ -5,13 +5,13 @@
   kconfig, kcoreaddons, kdbusaddons, kdeclarative, kio, kipi-plugins,
   knotifications, kscreen, kwidgetsaddons, kwindowsystem, kxmlgui, libkipi,
   qtx11extras, knewstuff, qttools,
-  desktopFileHook
+  patchDesktopFileExecHook
 }:
 
 mkDerivation {
   name = "spectacle";
   meta = with lib; { maintainers = with maintainers; [ ttuegel ]; };
-  nativeBuildInputs = [ extra-cmake-modules kdoctools desktopFileHook ];
+  nativeBuildInputs = [ extra-cmake-modules kdoctools patchDesktopFileExecHook ];
   buildInputs = [
     kconfig kcoreaddons kdbusaddons kdeclarative ki18n kio knotifications
     kscreen kwidgetsaddons kwindowsystem kxmlgui libkipi qtx11extras xcb-util-cursor
diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
index 80522fd002a5..177c45620ed9 100644
--- a/pkgs/applications/misc/barrier/default.nix
+++ b/pkgs/applications/misc/barrier/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, mkDerivation, desktopFileHook,
+{ stdenv, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, mkDerivation, patchDesktopFileExecHook,
   avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
 }:
 
@@ -13,7 +13,7 @@ mkDerivation rec {
     sha256 = "1fy7xjwqyisapf8wv50gwpbgbv5b4ldf7766w453h5iw10d18kh0";
   };
 
-  nativeBuildInputs = [ desktopFileHook ];
+  nativeBuildInputs = [ patchDesktopFileExecHook ];
   buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat qtbase ];
 
   meta = {
diff --git a/pkgs/applications/misc/ding/default.nix b/pkgs/applications/misc/ding/default.nix
index 2fc86a57c89d..99d956575d8d 100644
--- a/pkgs/applications/misc/ding/default.nix
+++ b/pkgs/applications/misc/ding/default.nix
@@ -1,4 +1,4 @@
-{ aspell, aspellDicts_de, aspellDicts_en, buildEnv, desktopFileHook, fetchurl, fortune, gnugrep, makeWrapper, stdenv, tk, tre }:
+{ aspell, aspellDicts_de, aspellDicts_en, buildEnv, patchDesktopFileExecHook, fetchurl, fortune, gnugrep, makeWrapper, stdenv, tk, tre }:
 let
   aspellEnv = buildEnv {
     name = "env-ding-aspell";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     sha256 = "0chjqs3z9zs1w3l7b5lsaj682rgnkf9kibcbzhggqqcn1pbvl5sq";
   };
 
-  nativeBuildInputs = [ makeWrapper desktopFileHook ];
+  nativeBuildInputs = [ makeWrapper patchDesktopFileExecHook ];
   buildInputs = [ aspellEnv fortune gnugrep tk tre ];
 
   patches = [ ./dict.patch ];
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 2a5cb0bf4f4c..99b8fe45f98b 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, autoconf, automake, gettext, intltool
 , libtool, pkgconfig, wrapGAppsHook, wrapPython, gobject-introspection
-, gtk3, python, pygobject3, hicolor-icon-theme, pyxdg, desktopFileHook
+, gtk3, python, pygobject3, hicolor-icon-theme, pyxdg, patchDesktopFileExecHook
 
 , withQuartz ? stdenv.isDarwin, ApplicationServices
 , withRandr ? stdenv.isLinux, libxcb
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     pkgconfig
     wrapGAppsHook
     wrapPython
-    desktopFileHook
+    patchDesktopFileExecHook
   ];
 
   configureFlags = [
diff --git a/pkgs/build-support/setup-hooks/desktop-files.sh b/pkgs/build-support/setup-hooks/desktop-files.sh
deleted file mode 100755
index 3047c45bc1bd..000000000000
--- a/pkgs/build-support/setup-hooks/desktop-files.sh
+++ /dev/null
@@ -1,57 +0,0 @@
-#!/bin/bash
-# the shebang is here for shellcheck
-
-# This setup hook will do the following to any installed desktop file:
-# replace Exec=/any/path/to/foo by Exec=$out/bin/foo if
-# $out/bin/foo exists and is executable
-# It can also pick foo in buildInputs.
-
-fixupOutputHooks+=('autoPatchDesktopFiles;')
-
-autoPatchDesktopFiles () {
-    # shellcheck disable=2154
-    dir="${!outputBin}/share/applications";
-    if [[ -d $dir ]]; then
-        patchDesktopFiles "$dir";
-    fi;
-}
-
-patchDesktopFiles () {
-    echo "fixing Exec= paths in desktop files of $1";
-    for desktopFile in "$1"/**.desktop; do
-        lines="$(grep -E '^\s*Exec' "$desktopFile")"
-        IFS=$'\n';
-        for line in $lines; do
-            execname="$(<<<"$line" cut -d= -f2 | sed -r 's@\s*(\S*).*@\1@')";
-            case "$execname" in
-                # skip cases which need unescaping
-                \"*)
-                    echo "Quoted Exec= clause in $desktopFile, skipping";
-                    continue;;
-                *\\*)
-                    echo "Quoted Exec= clause in $desktopFile, skipping";
-                    continue;;
-                *)
-                    # we look in $out/bin and buildInputs
-                    dirs="${!outputBin}/bin:$HOST_PATH";
-                    success=;
-                    IFS=:
-                    for dir in $dirs; do
-                        absolute="$dir/$(basename "$execname")";
-                        if [[ -x $absolute ]]; then
-                            echo "Fixing Exec=$execname to Exec=$absolute in $desktopFile"
-                            substituteInPlace "$desktopFile" --replace "$line" "${line/$execname/$absolute}"
-                            success=1;
-                            break;
-                        fi;
-                    done
-                    if [[ -z $success ]]; then
-                        echo "Error: $desktopFile has Exec=$execname which is not found in $dirs or is not executable.";
-                        exit 1;
-                    fi;;
-            esac
-        done
-    done
-}
-
-
diff --git a/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh b/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh
new file mode 100755
index 000000000000..4e309a065708
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh
@@ -0,0 +1,57 @@
+#!/bin/bash
+# the shebang is here for shellcheck
+
+# This setup hook will do the following to any installed desktop file:
+# replace Exec=/any/path/to/foo by Exec=$out/bin/foo if
+# $out/bin/foo exists and is executable
+# It can also pick foo in buildInputs.
+
+fixupOutputHooks+=('autoPatchDesktopFileExec;')
+
+autoPatchDesktopFileExec () {
+    # shellcheck disable=2154
+    dir="${!outputBin}/share/applications";
+    if [[ -d $dir ]]; then
+        patchDesktopFileExecIn "$dir";
+    fi;
+}
+
+patchDesktopFileExecIn () {
+    echo "fixing Exec= paths in desktop files of $1";
+    for desktopFile in "$1"/**.desktop; do
+        lines="$(grep -E '^\s*Exec' "$desktopFile")"
+        IFS=$'\n';
+        for line in $lines; do
+            execname="$(<<<"$line" cut -d= -f2 | sed -r 's@\s*(\S*).*@\1@')";
+            case "$execname" in
+                # skip cases which need unescaping
+                \"*)
+                    echo "Quoted Exec= clause in $desktopFile, skipping";
+                    continue;;
+                *\\*)
+                    echo "Quoted Exec= clause in $desktopFile, skipping";
+                    continue;;
+                *)
+                    # we look in $out/bin and buildInputs
+                    dirs="${!outputBin}/bin:$HOST_PATH";
+                    success=;
+                    IFS=:
+                    for dir in $dirs; do
+                        absolute="$dir/$(basename "$execname")";
+                        if [[ -x $absolute ]]; then
+                            echo "Fixing Exec=$execname to Exec=$absolute in $desktopFile"
+                            substituteInPlace "$desktopFile" --replace "$line" "${line/$execname/$absolute}"
+                            success=1;
+                            break;
+                        fi;
+                    done
+                    if [[ -z $success ]]; then
+                        echo "Error: $desktopFile has Exec=$execname which is not found in $dirs or is not executable.";
+                        exit 1;
+                    fi;;
+            esac
+        done
+    done
+}
+
+
diff --git a/pkgs/desktops/deepin/deepin-wm/default.nix b/pkgs/desktops/deepin/deepin-wm/default.nix
index 299bc8a4c2e6..3930bab19418 100644
--- a/pkgs/desktops/deepin/deepin-wm/default.nix
+++ b/pkgs/desktops/deepin/deepin-wm/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, pkgconfig, intltool, libtool, vala, gnome3,
   dbus, bamf, clutter-gtk, pantheon, libgee, libcanberra-gtk3,
   libwnck3, deepin-menu, deepin-mutter, deepin-wallpapers,
-  deepin-desktop-schemas, wrapGAppsHook, desktopFileHook, deepin }:
+  deepin-desktop-schemas, wrapGAppsHook, patchDesktopFileExecHook, deepin }:
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     gnome3.gnome-common
     wrapGAppsHook
     deepin.setupHook
-    desktopFileHook
+    patchDesktopFileExecHook
   ];
 
   buildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df94fda0ddd5..7813af261967 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -143,8 +143,8 @@ in
     deps = [ innoextract file-rename ]; }
     ../build-support/setup-hooks/gog-unpack.sh;
 
-  desktopFileHook = makeSetupHook {}
-    ../build-support/setup-hooks/desktop-files.sh;
+  patchDesktopFileExecHook = makeSetupHook {}
+    ../build-support/setup-hooks/patch-desktop-file-exec.sh;
 
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
