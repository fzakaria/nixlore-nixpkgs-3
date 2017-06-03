From: "Matthijs Steen" <emailmatthijs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcursor themes: added the comix, flatbed, gruppled, polar and premium xcursor themes
Date: Sat, 03 Jun 2017 22:36:22 +0000
Message-ID: <26365.patch.392904e9e160@nixpkgs.nixlore.dev>
In-Reply-To: <26365@nixpkgs.nixlore.dev>
References: <26365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26365/commits/392904e9e16056b3611f244739ae8d44152a69eb
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/comix-xcursor-theme/default.nix     | 34 ++++++++++++++
 .../icons/flatbed-xcursor-theme/default.nix   | 34 ++++++++++++++
 .../icons/polar-xcursor-theme/default.nix     | 45 +++++++++++++++++++
 .../icons/premium-xcursor-theme/default.nix   | 29 ++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++
 5 files changed, 150 insertions(+)
 create mode 100644 pkgs/data/icons/comix-xcursor-theme/default.nix
 create mode 100644 pkgs/data/icons/flatbed-xcursor-theme/default.nix
 create mode 100644 pkgs/data/icons/polar-xcursor-theme/default.nix
 create mode 100644 pkgs/data/icons/premium-xcursor-theme/default.nix

diff --git a/pkgs/data/icons/comix-xcursor-theme/default.nix b/pkgs/data/icons/comix-xcursor-theme/default.nix
new file mode 100644
index 000000000000..cf55b40268e5
--- /dev/null
+++ b/pkgs/data/icons/comix-xcursor-theme/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchurl, libX11, libXcursor, variants ?
+  [      "Black"      "Blue"      "Green"      "Orange"      "Red"      "White"
+    "Slim-Black" "Slim-Blue" "Slim-Green" "Slim-Orange" "Slim-Red" "Slim-White" ] }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "${package-name}-${version}";
+  package-name = "comix-xcursor-theme";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "http://www.limitland.de/downloads/comixcursors/ComixCursors-${version}.tar.bz2";
+    sha256 = "0j16pihx39kqzw4zyzdlc6qhd1sb8q0kpprz2zz0wia36wvdgsci";
+  };
+  sourceRoot = ".";
+
+  buildInputs = [ libX11 libXcursor ];
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    for theme in ${concatStringsSep " " variants}; do
+      cp -R ComixCursors-$theme $out/share/icons/
+    done
+  '';
+
+  meta = {
+    description = "Comix X cursor theme";
+    homepage = http://www.limitland.de/comixcursors;
+    platforms = platforms.all;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ msteen ];
+  };
+}
diff --git a/pkgs/data/icons/flatbed-xcursor-theme/default.nix b/pkgs/data/icons/flatbed-xcursor-theme/default.nix
new file mode 100644
index 000000000000..606de4acc9ac
--- /dev/null
+++ b/pkgs/data/icons/flatbed-xcursor-theme/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchurl, libX11, libXcursor, variants ?
+  [    "Black"    "Blue"    "Green"    "Orange"    "White"
+    "LH-Black" "LH-Blue" "LH-Green" "LH-Orange" "LH-White" ] }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "${package-name}-${version}";
+  package-name = "flatbed-xcursor-theme";
+  version = "0.4";
+
+  src = fetchurl {
+    url = "http://www.limitland.de/downloads/flatbedcursors/FlatbedCursors-${version}.tar.bz2";
+    sha256 = "0rwwdyfqikz42fl7srskr91gx8dz0iwswb4zp4lhllcyxv57g9cn";
+  };
+  sourceRoot = ".";
+
+  buildInputs = [ libX11 libXcursor ];
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    for theme in ${concatStringsSep " " variants}; do
+      cp -R FlatbedCursors-$theme $out/share/icons/
+    done
+  '';
+
+  meta = {
+    description = "Flatbed X cursor theme";
+    homepage = http://www.limitland.de/flatbedcursors;
+    platforms = platforms.all;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ msteen ];
+  };
+}
diff --git a/pkgs/data/icons/polar-xcursor-theme/default.nix b/pkgs/data/icons/polar-xcursor-theme/default.nix
new file mode 100644
index 000000000000..60af9848a927
--- /dev/null
+++ b/pkgs/data/icons/polar-xcursor-theme/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, lib, fetchurl, variants ? [ "Blue" "Green" ] }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "${package-name}-${version}";
+  package-name = "polar-xcursor-theme";
+  version = "1.4";
+
+  src = fetchurl {
+    url = "https://dl.opendesktop.org/api/files/download/id/1460735356/27913-PolarCursorThemes.tar.bz2";
+    sha256 = "15lmfgpzq9zfsd6q80zp3ylqdxsqmdrl5ykvwlw11qhxzl34viz4";
+  };
+
+  installPhase = ''
+    for theme in ${concatStringsSep " " variants}; do
+      mkdir -p $out/share/icons/$theme
+      cp -R PolarCursorTheme-$theme/{cursors,index.theme} $out/share/icons/PolarCursorTheme-$theme/
+      pushd $out/share/icons/PolarCursorTheme-$theme/cursors
+      # Extracted from one of the comments on this theme.
+      ln -s xterm ibeam
+      ln -s question_arrow whats_this
+      ln -s watch wait
+      ln -s fleur size_all
+      ln -s bottom_right_corner size_fdiag
+      ln -s bottom_left_corner size_bdiag
+      ln -s right_side size_hor
+      ln -s top_side size_ver
+      ln -s hand pointer
+      ln -s hand pointing_hand
+      ln -s dnd-none forbidden
+      ln -s HandGrab openhand
+      ln -s HandSqueezed closedhand
+      popd
+    done
+  '';
+
+  meta = {
+    description = "Polar X cursor theme";
+    homepage = http://www.kde-look.org/content/show.php?content=27913;
+    platforms = platforms.all;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ msteen ];
+  };
+}
diff --git a/pkgs/data/icons/premium-xcursor-theme/default.nix b/pkgs/data/icons/premium-xcursor-theme/default.nix
new file mode 100644
index 000000000000..8ed49095603a
--- /dev/null
+++ b/pkgs/data/icons/premium-xcursor-theme/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchurl, variants ? [ "Premium" "Premium-left" ] }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "${package-name}-${version}";
+  package-name = "premium-xcursor-theme";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://dl.opendesktop.org/api/files/download/id/1460735120/14485-Premium-${version}.tar.bz2";
+    sha256 = "15lmfgpzq8zfsd6q80zp3ylqdxsqmdrl5ykvwlw11qhxzl34viz4";
+  };
+
+  installPhase = ''
+    for theme in ${concatStringsSep " " variants}; do
+      mkdir -p $out/share/icons/$theme
+      cp -R $theme/{cursors,index.theme} $out/share/icons/$theme/
+    done
+  '';
+
+  meta = {
+    description = "Premium X cursor theme";
+    homepage = http://www.kde-look.org/content/show.php?content=14485;
+    platforms = platforms.all;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ msteen ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bca3cee8905..022f84ae9839 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12682,6 +12682,8 @@ with pkgs;
 
   comic-relief = callPackage ../data/fonts/comic-relief {};
 
+  comix-xcursor-theme = callPackage ../data/icons/comix-xcursor-theme { };
+
   coreclr = callPackage ../development/compilers/coreclr { };
 
   corefonts = callPackage ../data/fonts/corefonts { };
@@ -12768,6 +12770,8 @@ with pkgs;
 
   fira-mono = callPackage ../data/fonts/fira-mono { };
 
+  flatbed-xcursor-theme = callPackage ../data/icons/flatbed-xcursor-theme { };
+
   font-awesome-ttf = callPackage ../data/fonts/font-awesome-ttf { };
 
   freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
@@ -12921,12 +12925,16 @@ with pkgs;
   paratype-pt-sans = callPackage ../data/fonts/paratype-pt/sans.nix {};
   paratype-pt-serif = callPackage ../data/fonts/paratype-pt/serif.nix {};
 
+  polar-xcursor-theme = callPackage ../data/icons/polar-xcursor-theme { };
+
   poly = callPackage ../data/fonts/poly { };
 
   posix_man_pages = callPackage ../data/documentation/man-pages-posix { };
 
   powerline-fonts = callPackage ../data/fonts/powerline-fonts { };
 
+  premium-xcursor-theme = callPackage ../data/icons/premium-xcursor-theme { };
+
   profont = callPackage ../data/fonts/profont { };
 
   proggyfonts = callPackage ../data/fonts/proggyfonts { };
