From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] desktopFileHook: init
Date: Tue, 03 Sep 2019 23:23:03 +0000
Message-ID: <68035.patch.ad3526a818e8@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035/commits/ad3526a818e80337b0d3d5e45f85016c41ec9866
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this setup hook rewrites Exec= to an absolute path in desktop entries,
like what patchShebangs does to scripts.
---
 pkgs/applications/audio/klystrack/default.nix |  8 +--
 pkgs/applications/kde/spectacle.nix           | 11 ++--
 pkgs/applications/misc/barrier/default.nix    |  7 +--
 pkgs/applications/misc/ding/default.nix       |  7 +--
 pkgs/applications/misc/redshift/default.nix   | 12 +---
 .../setup-hooks/desktop-files.sh              | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 7 files changed, 73 insertions(+), 31 deletions(-)
 create mode 100755 pkgs/build-support/setup-hooks/desktop-files.sh

diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
index 5e8dc060c28c..99e0a3fe0897 100644
--- a/pkgs/applications/audio/klystrack/default.nix
+++ b/pkgs/applications/audio/klystrack/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, fetchpatch
 , SDL2, SDL2_image
-, pkgconfig
+, pkgconfig, desktopFileHook
 }:
 
 stdenv.mkDerivation rec {
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     SDL2 SDL2_image
   ];
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig desktopFileHook ];
 
   patches = [
     (fetchpatch {
@@ -37,9 +37,7 @@ stdenv.mkDerivation rec {
     cp -R key $out/lib/klystrack
 
     install -DT icon/256x256.png $out/share/icons/hicolor/256x256/apps/klystrack.png
-    mkdir -p $out/share/applications
-    substitute linux/klystrack.desktop $out/share/applications/klystrack.desktop \
-      --replace "klystrack %f" "$out/bin/klystrack %f"
+    install -Dt $out/share/applications linux/klystrack.desktop
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/kde/spectacle.nix b/pkgs/applications/kde/spectacle.nix
index 58eb288f6cc2..df004ab8933c 100644
--- a/pkgs/applications/kde/spectacle.nix
+++ b/pkgs/applications/kde/spectacle.nix
@@ -4,21 +4,18 @@
   ki18n, xcb-util-cursor,
   kconfig, kcoreaddons, kdbusaddons, kdeclarative, kio, kipi-plugins,
   knotifications, kscreen, kwidgetsaddons, kwindowsystem, kxmlgui, libkipi,
-  qtx11extras, knewstuff, qttools
+  qtx11extras, knewstuff, qttools,
+  desktopFileHook
 }:
 
 mkDerivation {
   name = "spectacle";
   meta = with lib; { maintainers = with maintainers; [ ttuegel ]; };
-  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  nativeBuildInputs = [ extra-cmake-modules kdoctools desktopFileHook ];
   buildInputs = [
     kconfig kcoreaddons kdbusaddons kdeclarative ki18n kio knotifications
     kscreen kwidgetsaddons kwindowsystem kxmlgui libkipi qtx11extras xcb-util-cursor
-    knewstuff
+    knewstuff qttools
   ];
-  postPatch = ''
-    substituteInPlace desktop/org.kde.spectacle.desktop \
-      --replace "Exec=qdbus" "Exec=${lib.getBin qttools}/bin/qdbus"
-  '';
   propagatedUserEnvPkgs = [ kipi-plugins libkipi ];
 }
diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
index 5d3564f38e6a..80522fd002a5 100644
--- a/pkgs/applications/misc/barrier/default.nix
+++ b/pkgs/applications/misc/barrier/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, mkDerivation,
+{ stdenv, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, mkDerivation, desktopFileHook,
   avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
 }:
 
@@ -13,12 +13,9 @@ mkDerivation rec {
     sha256 = "1fy7xjwqyisapf8wv50gwpbgbv5b4ldf7766w453h5iw10d18kh0";
   };
 
+  nativeBuildInputs = [ desktopFileHook ];
   buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat qtbase ];
 
-  postFixup = ''
-    substituteInPlace "$out/share/applications/barrier.desktop" --replace "Exec=barrier" "Exec=$out/bin/barrier"
-  '';
-
   meta = {
     description = "Open-source KVM software";
     longDescription = ''
diff --git a/pkgs/applications/misc/ding/default.nix b/pkgs/applications/misc/ding/default.nix
index e76f95b6a50d..2fc86a57c89d 100644
--- a/pkgs/applications/misc/ding/default.nix
+++ b/pkgs/applications/misc/ding/default.nix
@@ -1,4 +1,4 @@
-{ aspell, aspellDicts_de, aspellDicts_en, buildEnv, fetchurl, fortune, gnugrep, makeWrapper, stdenv, tk, tre }:
+{ aspell, aspellDicts_de, aspellDicts_en, buildEnv, desktopFileHook, fetchurl, fortune, gnugrep, makeWrapper, stdenv, tk, tre }:
 let
   aspellEnv = buildEnv {
     name = "env-ding-aspell";
@@ -17,7 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "0chjqs3z9zs1w3l7b5lsaj682rgnkf9kibcbzhggqqcn1pbvl5sq";
   };
 
-  buildInputs = [ aspellEnv fortune gnugrep makeWrapper tk tre ];
+  nativeBuildInputs = [ makeWrapper desktopFileHook ];
+  buildInputs = [ aspellEnv fortune gnugrep tk tre ];
 
   patches = [ ./dict.patch ];
 
@@ -34,8 +35,6 @@ stdenv.mkDerivation rec {
 
     sed -i "s@/usr/bin/fortune@fortune@g" ding
 
-    sed -i "s@/usr/bin/ding@$out/bin/ding@g" ding.desktop
-
     cp -v ding $out/bin/
     cp -v de-en.txt $out/share/dict/
     cp -v ding.1 $out/share/man/man1/
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index d8512754f6a7..2a5cb0bf4f4c 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, autoconf, automake, gettext, intltool
 , libtool, pkgconfig, wrapGAppsHook, wrapPython, gobject-introspection
-, gtk3, python, pygobject3, hicolor-icon-theme, pyxdg
+, gtk3, python, pygobject3, hicolor-icon-theme, pyxdg, desktopFileHook
 
 , withQuartz ? stdenv.isDarwin, ApplicationServices
 , withRandr ? stdenv.isLinux, libxcb
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     pkgconfig
     wrapGAppsHook
     wrapPython
+    desktopFileHook
   ];
 
   configureFlags = [
@@ -64,15 +65,6 @@ stdenv.mkDerivation rec {
 
   postFixup = "wrapPythonPrograms";
 
-  # the geoclue agent may inspect these paths and expect them to be
-  # valid without having the correct $PATH set
-  postInstall = ''
-    substituteInPlace $out/share/applications/redshift.desktop \
-      --replace 'Exec=redshift' "Exec=$out/bin/redshift"
-    substituteInPlace $out/share/applications/redshift.desktop \
-      --replace 'Exec=redshift-gtk' "Exec=$out/bin/redshift-gtk"
-  '';
-
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/build-support/setup-hooks/desktop-files.sh b/pkgs/build-support/setup-hooks/desktop-files.sh
new file mode 100755
index 000000000000..9df806c5f226
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/desktop-files.sh
@@ -0,0 +1,56 @@
+#!/bin/bash
+# the shebang is here for shellcheck
+
+# This setup hook will do the following to any installed desktop file:
+# replace Exec=/any/path/to/foo by Exec=$out/bin/foo if
+# $out/bin/foo exists and is executable
+# It can also pick foo in buildInputs.
+
+fixupOutputHooks+=('autoPatchDesktopFiles;')
+
+autoPatchDesktopFiles () {
+    # shellcheck disable=2154
+    dir="${!outputBin}/share/applications";
+    if [[ -d $dir ]]; then
+        patchDesktopFiles "$dir";
+    fi;
+}
+
+patchDesktopFiles () {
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
+                        echo "Warning: $desktopFile has Exec=$execname which is not found in $dirs or is not executable.";
+                    fi;;
+            esac
+        done
+    done
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2091d2b6f86e..df94fda0ddd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -143,6 +143,9 @@ in
     deps = [ innoextract file-rename ]; }
     ../build-support/setup-hooks/gog-unpack.sh;
 
+  desktopFileHook = makeSetupHook {}
+    ../build-support/setup-hooks/desktop-files.sh;
+
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
