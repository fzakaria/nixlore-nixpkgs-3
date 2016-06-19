From: "Severen Redwood" <severen@shrike.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Clean up the inconsistent naming of themes
Date: Sun, 19 Jun 2016 05:35:14 +0000
Message-ID: <16328.patch.e83687fe8ef1@nixpkgs.nixlore.dev>
In-Reply-To: <16328@nixpkgs.nixlore.dev>
References: <16328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16328/commits/e83687fe8ef183aa9afc46bbbcce797d6232ccc2
X-GitHub-Login: severen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/numix-gtk-theme/default.nix | 31 --------------------
 pkgs/misc/themes/numix/default.nix           | 31 ++++++++++++++++++++
 pkgs/misc/themes/paper-gtk-theme/default.nix | 31 --------------------
 pkgs/misc/themes/paper/default.nix           | 31 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +--
 5 files changed, 64 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/misc/themes/numix-gtk-theme/default.nix
 create mode 100644 pkgs/misc/themes/numix/default.nix
 delete mode 100644 pkgs/misc/themes/paper-gtk-theme/default.nix
 create mode 100644 pkgs/misc/themes/paper/default.nix

diff --git a/pkgs/misc/themes/numix-gtk-theme/default.nix b/pkgs/misc/themes/numix-gtk-theme/default.nix
deleted file mode 100644
index b8dac2540090..000000000000
--- a/pkgs/misc/themes/numix-gtk-theme/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchFromGitHub, sass, glib, libxml2, gdk_pixbuf
-, gtk-engine-murrine
-}:
-
-stdenv.mkDerivation rec {
-  version = "2016-06-12";
-  name = "numix-gtk-theme-${version}";
-
-  src = fetchFromGitHub {
-    repo = "numix-gtk-theme";
-    owner = "numixproject";
-    rev = "1d941a15971f43fb2f5675c7059bf313b78797fc";
-    sha256 = "14b1gl761acdza4bkqr6dvsblvi2wsph79j5jircxfd3wgvm756i";
-  };
-
-  nativeBuildInputs = [ sass glib libxml2 gdk_pixbuf ];
-
-  buildInputs = [ gtk-engine-murrine ];
-
-  postPatch = ''
-    substituteInPlace Makefile --replace '$(DESTDIR)'/usr $out
-  '';
-
-  meta = {
-    description = "Modern flat theme with a combination of light and dark elements (GNOME, Unity, Xfce and Openbox)";
-    homepage = https://numixproject.org;
-    license = stdenv.lib.licenses.gpl3Plus;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/misc/themes/numix/default.nix b/pkgs/misc/themes/numix/default.nix
new file mode 100644
index 000000000000..b8dac2540090
--- /dev/null
+++ b/pkgs/misc/themes/numix/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, sass, glib, libxml2, gdk_pixbuf
+, gtk-engine-murrine
+}:
+
+stdenv.mkDerivation rec {
+  version = "2016-06-12";
+  name = "numix-gtk-theme-${version}";
+
+  src = fetchFromGitHub {
+    repo = "numix-gtk-theme";
+    owner = "numixproject";
+    rev = "1d941a15971f43fb2f5675c7059bf313b78797fc";
+    sha256 = "14b1gl761acdza4bkqr6dvsblvi2wsph79j5jircxfd3wgvm756i";
+  };
+
+  nativeBuildInputs = [ sass glib libxml2 gdk_pixbuf ];
+
+  buildInputs = [ gtk-engine-murrine ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace '$(DESTDIR)'/usr $out
+  '';
+
+  meta = {
+    description = "Modern flat theme with a combination of light and dark elements (GNOME, Unity, Xfce and Openbox)";
+    homepage = https://numixproject.org;
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
+  };
+}
diff --git a/pkgs/misc/themes/paper-gtk-theme/default.nix b/pkgs/misc/themes/paper-gtk-theme/default.nix
deleted file mode 100644
index 5dfb54fa493c..000000000000
--- a/pkgs/misc/themes/paper-gtk-theme/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
-
-stdenv.mkDerivation rec {
-  version = "2016-05-27";
-  name = "paper-gtk-theme-${version}";
-
-  src = fetchFromGitHub {
-    owner = "snwh";
-    repo = "paper-gtk-theme";
-    rev = "06fb8b41743dd99410c08a9beabc323e6631d009";
-    sha256 = "1gffjsgs43rvxs8ryd5c3yfrp3a69d5wvjmiixwwp1qn1fr46dni";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  buildInputs = [ gtk_engines ];
-
-  postPatch = ''
-    substituteInPlace Makefile.am --replace '$(DESTDIR)'/usr $out
-  '';
-
-  preferLocalBuild = true;
-
-  meta = with stdenv.lib; {
-    description = "A modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
-    homepage = "http://snwh.org/paper";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.simonvandel maintainers.romildo ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/misc/themes/paper/default.nix b/pkgs/misc/themes/paper/default.nix
new file mode 100644
index 000000000000..5dfb54fa493c
--- /dev/null
+++ b/pkgs/misc/themes/paper/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
+
+stdenv.mkDerivation rec {
+  version = "2016-05-27";
+  name = "paper-gtk-theme-${version}";
+
+  src = fetchFromGitHub {
+    owner = "snwh";
+    repo = "paper-gtk-theme";
+    rev = "06fb8b41743dd99410c08a9beabc323e6631d009";
+    sha256 = "1gffjsgs43rvxs8ryd5c3yfrp3a69d5wvjmiixwwp1qn1fr46dni";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [ gtk_engines ];
+
+  postPatch = ''
+    substituteInPlace Makefile.am --replace '$(DESTDIR)'/usr $out
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with stdenv.lib; {
+    description = "A modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
+    homepage = "http://snwh.org/paper";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.simonvandel maintainers.romildo ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6c8ecb6ae88..ad3d07ebbf22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2817,7 +2817,7 @@ in
 
   pamtester = callPackage ../tools/security/pamtester { };
 
-  paper-gtk-theme = callPackage ../misc/themes/paper-gtk-theme { };
+  paper-gtk-theme = callPackage ../misc/themes/paper { };
 
   par2cmdline = callPackage ../tools/networking/par2cmdline { };
 
@@ -15843,7 +15843,7 @@ in
 
   gnome_themes_standard = gnome3.gnome_themes_standard;
 
-  numix-gtk-theme = callPackage ../misc/themes/numix-gtk-theme { };
+  numix-gtk-theme = callPackage ../misc/themes/numix { };
 
   kde5PackagesFun = self: with self; {
 
