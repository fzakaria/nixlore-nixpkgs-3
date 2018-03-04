From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin-icon-theme: move to deepin meta package
Date: Sun, 04 Mar 2018 03:23:47 +0000
Message-ID: <36277.patch.c714c92d7938@nixpkgs.nixlore.dev>
In-Reply-To: <36277@nixpkgs.nixlore.dev>
References: <36277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36277/commits/c714c92d7938fc376a336026778a7bd6ac19c776
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/deepin-icon-theme/default.nix | 39 -------------------
 .../deepin/deepin-icon-theme/default.nix      | 39 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  2 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 41 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/data/icons/deepin-icon-theme/default.nix
 create mode 100644 pkgs/desktops/deepin/deepin-icon-theme/default.nix

diff --git a/pkgs/data/icons/deepin-icon-theme/default.nix b/pkgs/data/icons/deepin-icon-theme/default.nix
deleted file mode 100644
index 7a422beb9924..000000000000
--- a/pkgs/data/icons/deepin-icon-theme/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchFromGitHub, gtk3, papirus-icon-theme }:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  pname = "deepin-icon-theme";
-  version = "15.12.52";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    sha256 = "141in9jlflmckd8rg4605dfks84p1p6b1zdbhbiwrg11xbl66f3l";
-    
-    # Get rid of case collision in file names, which is an issue in
-    # darwin where file names are case insensitive.
-    extraPostFetch = ''
-      rm "$out"/Sea/apps/scalable/TeXmacs.svg
-      rm "$out"/deepin/apps/48/TeXmacs.svg
-    ''; 
-  };
-
-  nativeBuildInputs = [ gtk3 papirus-icon-theme ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postFixup = ''
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Deepin icon theme";
-    homepage = https://github.com/linuxdeepin/deepin-icon-theme;
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/desktops/deepin/deepin-icon-theme/default.nix b/pkgs/desktops/deepin/deepin-icon-theme/default.nix
new file mode 100644
index 000000000000..7a422beb9924
--- /dev/null
+++ b/pkgs/desktops/deepin/deepin-icon-theme/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, gtk3, papirus-icon-theme }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "deepin-icon-theme";
+  version = "15.12.52";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "141in9jlflmckd8rg4605dfks84p1p6b1zdbhbiwrg11xbl66f3l";
+    
+    # Get rid of case collision in file names, which is an issue in
+    # darwin where file names are case insensitive.
+    extraPostFetch = ''
+      rm "$out"/Sea/apps/scalable/TeXmacs.svg
+      rm "$out"/deepin/apps/48/TeXmacs.svg
+    ''; 
+  };
+
+  nativeBuildInputs = [ gtk3 papirus-icon-theme ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postFixup = ''
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Deepin icon theme";
+    homepage = https://github.com/linuxdeepin/deepin-icon-theme;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 012851485c90..b03349ce2dff 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -7,6 +7,8 @@ let
 
     deepin-gtk-theme = callPackage ./deepin-gtk-theme { };
 
+    deepin-icon-theme = callPackage ./deepin-icon-theme { };
+
     deepin-terminal = callPackage ./deepin-terminal {
       inherit (pkgs.gnome3) libgee vte;
       wnck = pkgs.libwnck3;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 186e75e60dde..9f1750b2b10d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13968,8 +13968,6 @@ with pkgs;
 
   crimson = callPackage ../data/fonts/crimson {};
 
-  deepin-icon-theme = callPackage ../data/icons/deepin-icon-theme { };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts {
     inherit (perlPackages) FontTTF;
   });
