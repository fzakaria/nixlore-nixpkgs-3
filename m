From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] materia-theme: move to pkgs/data/themes
Date: Tue, 04 Dec 2018 02:32:36 +0000
Message-ID: <51492.patch.c46915c9c160@nixpkgs.nixlore.dev>
In-Reply-To: <51492@nixpkgs.nixlore.dev>
References: <51492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51492/commits/c46915c9c1604c057026547a64014f430bbc15ad
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/materia-theme/default.nix | 38 ++++++++++++++++++++++
 pkgs/misc/themes/materia-theme/default.nix | 38 ----------------------
 pkgs/top-level/all-packages.nix            |  5 ++-
 3 files changed, 40 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/data/themes/materia-theme/default.nix
 delete mode 100644 pkgs/misc/themes/materia-theme/default.nix

diff --git a/pkgs/data/themes/materia-theme/default.nix b/pkgs/data/themes/materia-theme/default.nix
new file mode 100644
index 000000000000..f081078d3afd
--- /dev/null
+++ b/pkgs/data/themes/materia-theme/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, gnome3, libxml2, gtk-engine-murrine, gdk_pixbuf, librsvg, bc }:
+
+stdenv.mkDerivation rec {
+  name = "materia-theme-${version}";
+  version = "20181125";
+
+  src = fetchFromGitHub {
+    owner = "nana-4";
+    repo = "materia-theme";
+    rev = "v${version}";
+    sha256 = "17gsgll2m534lwvpffqisdmhhmn0da419wnpq39wv5cjnmk0q3by";
+  };
+
+  nativeBuildInputs = [ gnome3.glib libxml2 bc ];
+
+  buildInputs = [ gnome3.gnome-themes-extra gdk_pixbuf librsvg ];
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    patchShebangs install.sh
+    sed -i install.sh \
+      -e "s|if .*which gnome-shell.*;|if true;|" \
+      -e "s|CURRENT_GS_VERSION=.*$|CURRENT_GS_VERSION=${stdenv.lib.versions.majorMinor gnome3.gnome-shell.version}|"
+    ./install.sh --dest $out/share/themes
+    rm $out/share/themes/*/COPYING
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Material Design theme for GNOME/GTK+ based desktop environments";
+    homepage = https://github.com/nana-4/materia-theme;
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    maintainers = [ maintainers.mounium ];
+  };
+}
diff --git a/pkgs/misc/themes/materia-theme/default.nix b/pkgs/misc/themes/materia-theme/default.nix
deleted file mode 100644
index f081078d3afd..000000000000
--- a/pkgs/misc/themes/materia-theme/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ stdenv, fetchFromGitHub, gnome3, libxml2, gtk-engine-murrine, gdk_pixbuf, librsvg, bc }:
-
-stdenv.mkDerivation rec {
-  name = "materia-theme-${version}";
-  version = "20181125";
-
-  src = fetchFromGitHub {
-    owner = "nana-4";
-    repo = "materia-theme";
-    rev = "v${version}";
-    sha256 = "17gsgll2m534lwvpffqisdmhhmn0da419wnpq39wv5cjnmk0q3by";
-  };
-
-  nativeBuildInputs = [ gnome3.glib libxml2 bc ];
-
-  buildInputs = [ gnome3.gnome-themes-extra gdk_pixbuf librsvg ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    patchShebangs install.sh
-    sed -i install.sh \
-      -e "s|if .*which gnome-shell.*;|if true;|" \
-      -e "s|CURRENT_GS_VERSION=.*$|CURRENT_GS_VERSION=${stdenv.lib.versions.majorMinor gnome3.gnome-shell.version}|"
-    ./install.sh --dest $out/share/themes
-    rm $out/share/themes/*/COPYING
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A Material Design theme for GNOME/GTK+ based desktop environments";
-    homepage = https://github.com/nana-4/materia-theme;
-    license = licenses.gpl2;
-    platforms = platforms.all;
-    maintainers = [ maintainers.mounium ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4354acf0ca8..e2e08ee676d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15438,6 +15438,8 @@ in
 
   man-pages = callPackage ../data/documentation/man-pages { };
 
+  materia-theme = callPackage ../data/themes/materia-theme { };
+
   material-icons = callPackage ../data/fonts/material-icons { };
 
   meslo-lg = callPackage ../data/fonts/meslo-lg {};
@@ -22197,9 +22199,6 @@ in
 
   matcha = callPackage ../misc/themes/matcha { };
 
-  # previously known as flat-plat
-  materia-theme = callPackage ../misc/themes/materia-theme { };
-
   mess = callPackage ../misc/emulators/mess {
     inherit (pkgs.gnome2) GConf;
   };
