From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] * Glib/ATK/Pango/GTK+ updates.
Date: Sat, 14 Jul 2012 18:43:21 +0000
Message-ID: <48.patch.277bd69fa939@nixpkgs.nixlore.dev>
In-Reply-To: <48@nixpkgs.nixlore.dev>
References: <48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48/commits/277bd69fa9391824482b17fba65eddc9ad7a4b64
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

svn path=/nixpkgs/branches/x-updates/; revision=34145
---
 pkgs/development/libraries/atk/2.2.x.nix      | 36 -------------
 pkgs/development/libraries/atk/2.4.x.nix      | 36 +++++++++++++
 .../libraries/gdk-pixbuf/2.24.x.nix           | 31 -----------
 .../libraries/gdk-pixbuf/2.26.x.nix           | 30 +++++++++++
 pkgs/development/libraries/glib/2.30.x.nix    | 51 ------------------
 pkgs/development/libraries/glib/2.32.x.nix    | 53 +++++++++++++++++++
 pkgs/development/libraries/pango/1.29.x.nix   | 36 -------------
 pkgs/development/libraries/pango/1.30.x.nix   | 38 +++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +--
 9 files changed, 161 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/development/libraries/atk/2.2.x.nix
 create mode 100644 pkgs/development/libraries/atk/2.4.x.nix
 delete mode 100644 pkgs/development/libraries/gdk-pixbuf/2.24.x.nix
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/2.26.x.nix
 delete mode 100644 pkgs/development/libraries/glib/2.30.x.nix
 create mode 100644 pkgs/development/libraries/glib/2.32.x.nix
 delete mode 100644 pkgs/development/libraries/pango/1.29.x.nix
 create mode 100644 pkgs/development/libraries/pango/1.30.x.nix

diff --git a/pkgs/development/libraries/atk/2.2.x.nix b/pkgs/development/libraries/atk/2.2.x.nix
deleted file mode 100644
index d0f7e1097953..000000000000
--- a/pkgs/development/libraries/atk/2.2.x.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, perl, glib }:
-
-stdenv.mkDerivation rec {
-  name = "atk-2.2.0";
-
-  src = fetchurl {
-    url = mirror://gnome/sources/atk/2.2/atk-2.2.0.tar.xz;
-    sha256 = "17bkqg89l9hxbkgc76cxlin1bwczk7m6ikbccx677lrxh3kz08lb";
-  };
-
-  buildNativeInputs = [ pkgconfig perl ];
-
-  propagatedBuildInputs = [ glib ];
-
-  postInstall = "rm -rf $out/share/gtk-doc";
-
-  meta = {
-    description = "ATK, the accessibility toolkit";
-
-    longDescription = ''
-      ATK is the Accessibility Toolkit.  It provides a set of generic
-      interfaces allowing accessibility technologies such as screen
-      readers to interact with a graphical user interface.  Using the
-      ATK interfaces, accessibility tools have full access to view and
-      control running applications.
-    '';
-
-    homepage = http://library.gnome.org/devel/atk/;
-
-    license = "LGPLv2+";
-
-    maintainers = with stdenv.lib.maintainers; [ raskin urkud ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-
-}
diff --git a/pkgs/development/libraries/atk/2.4.x.nix b/pkgs/development/libraries/atk/2.4.x.nix
new file mode 100644
index 000000000000..94b0b1466546
--- /dev/null
+++ b/pkgs/development/libraries/atk/2.4.x.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, pkgconfig, perl, glib }:
+
+stdenv.mkDerivation rec {
+  name = "atk-2.4.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/atk/2.4/${name}.tar.xz";
+    sha256 = "091e9ce975a9fbbc7cd8fa64c9c389ffb7fa6cdde58b6d5c01b2c267093d888d";
+  };
+
+  buildNativeInputs = [ pkgconfig perl ];
+
+  propagatedBuildInputs = [ glib ];
+
+  postInstall = "rm -rf $out/share/gtk-doc";
+
+  meta = {
+    description = "ATK, the accessibility toolkit";
+
+    longDescription = ''
+      ATK is the Accessibility Toolkit.  It provides a set of generic
+      interfaces allowing accessibility technologies such as screen
+      readers to interact with a graphical user interface.  Using the
+      ATK interfaces, accessibility tools have full access to view and
+      control running applications.
+    '';
+
+    homepage = http://library.gnome.org/devel/atk/;
+
+    license = "LGPLv2+";
+
+    maintainers = with stdenv.lib.maintainers; [ raskin urkud ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+
+}
diff --git a/pkgs/development/libraries/gdk-pixbuf/2.24.x.nix b/pkgs/development/libraries/gdk-pixbuf/2.24.x.nix
deleted file mode 100644
index 5c0860196d39..000000000000
--- a/pkgs/development/libraries/gdk-pixbuf/2.24.x.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, glib, libtiff, libjpeg, libpng, libX11, xz
-, jasper }:
-
-stdenv.mkDerivation {
-  name = "gdk-pixbuf-2.24.1";
-
-  src = fetchurl {
-    url = mirror://gnome/sources/gdk-pixbuf/2.24/gdk-pixbuf-2.24.1.tar.xz;
-    sha256 = "1qdywh1r75lalb7z6s9pm6pmqx82chrrxqb8cdqi629nvc03yyns";
-  };
-
-  # !!! We might want to factor out the gdk-pixbuf-xlib subpackage.
-  buildInputs = [ libX11 ];
-
-  buildNativeInputs = [ pkgconfig ];
-
-  propagatedBuildInputs = [ glib libtiff libjpeg libpng jasper ];
-
-  configureFlags = "--with-libjasper --with-x11";
-
-  postInstall = "rm -rf $out/share/gtk-doc";
-
-  meta = {
-    description = "A library for image loading and manipulation";
-
-    homepage = http://library.gnome.org/devel/gdk-pixbuf/;
-
-    maintainers = [ stdenv.lib.maintainers.eelco ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/gdk-pixbuf/2.26.x.nix b/pkgs/development/libraries/gdk-pixbuf/2.26.x.nix
new file mode 100644
index 000000000000..07e66df33b57
--- /dev/null
+++ b/pkgs/development/libraries/gdk-pixbuf/2.26.x.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, pkgconfig, glib, libtiff, libjpeg, libpng, libX11, xz, jasper }:
+
+stdenv.mkDerivation rec {
+  name = "gdk-pixbuf-2.26.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gdk-pixbuf/2.26/${name}.tar.xz";
+    sha256 = "a60af12b58d9cc15ba4c680c6730ce5d38e8d664af1d575a379385b94b4ec7ba";
+  };
+
+  # !!! We might want to factor out the gdk-pixbuf-xlib subpackage.
+  buildInputs = [ libX11 ];
+
+  buildNativeInputs = [ pkgconfig ];
+
+  propagatedBuildInputs = [ glib libtiff libjpeg libpng jasper ];
+
+  configureFlags = "--with-libjasper --with-x11";
+
+  postInstall = "rm -rf $out/share/gtk-doc";
+
+  meta = {
+    description = "A library for image loading and manipulation";
+
+    homepage = http://library.gnome.org/devel/gdk-pixbuf/;
+
+    maintainers = [ stdenv.lib.maintainers.eelco ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/glib/2.30.x.nix b/pkgs/development/libraries/glib/2.30.x.nix
deleted file mode 100644
index 092fa7f27e09..000000000000
--- a/pkgs/development/libraries/glib/2.30.x.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gettext, perl, libiconv, zlib, libffi
-, python, pcre }:
-
-# TODO:
-# * Add gio-module-fam
-#     Problem: cyclic dependency on gamin
-#     Possible solution: build as a standalone module, set env. vars
-# * Make it build without python
-#     Problem: an example (test?) program needs it.
-#     Possible solution: disable compilation of this example somehow
-#     Reminder: add 'sed -e 's@python2\.[0-9]@python@' -i
-#       $out/bin/gtester-report' to postInstall if this is solved
-
-stdenv.mkDerivation rec {
-  name = "glib-2.30.3";
-
-  src = fetchurl {
-    url = mirror://gnome/sources/glib/2.30/glib-2.30.3.tar.xz;
-    sha256 = "09yxfajynbw78kji48z384lylp67kihfi1g78qrrjif4f5yb5jz6";
-  };
-
-  # configure script looks for d-bus but it is only needed for tests
-  buildInputs = [ pcre ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
-  buildNativeInputs = [ perl pkgconfig gettext python ];
-
-  propagatedBuildInputs = [ zlib libffi ];
-
-  configureFlags = "--with-pcre=system --disable-fam";
-
-  passthru.gioModuleDir = "lib/gio/modules";
-
-  postInstall = ''rm -rvf $out/share/gtk-doc'';
-
-  meta = {
-    description = "GLib, a C library of programming buildings blocks";
-
-    longDescription = ''
-      GLib provides the core application building blocks for libraries
-      and applications written in C.  It provides the core object
-      system used in GNOME, the main loop implementation, and a large
-      set of utility functions for strings and common data structures.
-    '';
-
-    homepage = http://www.gtk.org/;
-
-    license = "LGPLv2+";
-
-    maintainers = with stdenv.lib.maintainers; [raskin urkud];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/glib/2.32.x.nix b/pkgs/development/libraries/glib/2.32.x.nix
new file mode 100644
index 000000000000..10e675e18af9
--- /dev/null
+++ b/pkgs/development/libraries/glib/2.32.x.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, pkgconfig, gettext, perl, libiconv, zlib, libffi
+, python, pcre }:
+
+# TODO:
+# * Add gio-module-fam
+#     Problem: cyclic dependency on gamin
+#     Possible solution: build as a standalone module, set env. vars
+# * Make it build without python
+#     Problem: an example (test?) program needs it.
+#     Possible solution: disable compilation of this example somehow
+#     Reminder: add 'sed -e 's@python2\.[0-9]@python@' -i
+#       $out/bin/gtester-report' to postInstall if this is solved
+
+stdenv.mkDerivation rec {
+  name = "glib-2.32.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/glib/2.32/${name}.tar.xz";
+    sha256 = "b65ceb462807e4a2f91c95e4293ce6bbefca308cb44a1407bcfdd9e40363ff4d";
+  };
+
+  # configure script looks for d-bus but it is only needed for tests
+  buildInputs = [ pcre ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
+  buildNativeInputs = [ perl pkgconfig gettext python ];
+
+  propagatedBuildInputs = [ zlib libffi ];
+
+  configureFlags = "--with-pcre=system --disable-fam";
+
+  enableParallelBuilding = true;
+
+  passthru.gioModuleDir = "lib/gio/modules";
+
+  postInstall = ''rm -rvf $out/share/gtk-doc'';
+
+  meta = {
+    description = "GLib, a C library of programming buildings blocks";
+
+    longDescription = ''
+      GLib provides the core application building blocks for libraries
+      and applications written in C.  It provides the core object
+      system used in GNOME, the main loop implementation, and a large
+      set of utility functions for strings and common data structures.
+    '';
+
+    homepage = http://www.gtk.org/;
+
+    license = "LGPLv2+";
+
+    maintainers = with stdenv.lib.maintainers; [raskin urkud];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/pango/1.29.x.nix b/pkgs/development/libraries/pango/1.29.x.nix
deleted file mode 100644
index 6c5d0f4cebcc..000000000000
--- a/pkgs/development/libraries/pango/1.29.x.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gettext, x11, glib, cairo, libpng }:
-
-stdenv.mkDerivation rec {
-  name = "pango-1.29.4";
-
-  src = fetchurl {
-    url = mirror://gnome/sources/pango/1.29/pango-1.29.4.tar.xz;
-    sha256 = "0zqjq6ccv6mbah74rcvb03ksq1jwan21z37mdmqa56307sax3s3s";
-  };
-
-  buildInputs = stdenv.lib.optional stdenv.isDarwin gettext;
-
-  buildNativeInputs = [ pkgconfig ];
-
-  propagatedBuildInputs = [ x11 glib cairo libpng ];
-
-  postInstall = "rm -rf $out/share/gtk-doc";
-
-  meta = {
-    description = "A library for laying out and rendering of text, with an emphasis on internationalization";
-
-    longDescription = ''
-      Pango is a library for laying out and rendering of text, with an
-      emphasis on internationalization.  Pango can be used anywhere
-      that text layout is needed, though most of the work on Pango so
-      far has been done in the context of the GTK+ widget toolkit.
-      Pango forms the core of text and font handling for GTK+-2.x.
-    '';
-
-    homepage = http://www.pango.org/;
-    license = "LGPLv2+";
-
-    maintainers = with stdenv.lib.maintainers; [ raskin urkud ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/pango/1.30.x.nix b/pkgs/development/libraries/pango/1.30.x.nix
new file mode 100644
index 000000000000..d58efd79f781
--- /dev/null
+++ b/pkgs/development/libraries/pango/1.30.x.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, pkgconfig, gettext, x11, glib, cairo, libpng }:
+
+stdenv.mkDerivation rec {
+  name = "pango-1.30.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/pango/1.30/${name}.tar.xz";
+    sha256 = "7c6d2ab024affaed0e942f9279b818235f9c6a36d9fc50688f48d387f4102dff";
+  };
+
+  buildInputs = stdenv.lib.optional stdenv.isDarwin gettext;
+
+  buildNativeInputs = [ pkgconfig ];
+
+  propagatedBuildInputs = [ x11 glib cairo libpng ];
+
+  enableParallelBuilding = true;
+
+  postInstall = "rm -rf $out/share/gtk-doc";
+
+  meta = {
+    description = "A library for laying out and rendering of text, with an emphasis on internationalization";
+
+    longDescription = ''
+      Pango is a library for laying out and rendering of text, with an
+      emphasis on internationalization.  Pango can be used anywhere
+      that text layout is needed, though most of the work on Pango so
+      far has been done in the context of the GTK+ widget toolkit.
+      Pango forms the core of text and font handling for GTK+-2.x.
+    '';
+
+    homepage = http://www.pango.org/;
+    license = "LGPLv2+";
+
+    maintainers = with stdenv.lib.maintainers; [ raskin urkud ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0c8cff481cb..c5b8dde2624d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3658,23 +3658,23 @@ let
       gtkmm;
   };
 
-  glib = callPackage ../development/libraries/glib/2.30.x.nix { };
+  glib = callPackage ../development/libraries/glib/2.32.x.nix { };
 
   glibmm = callPackage ../development/libraries/glibmm/2.30.x.nix { };
 
   glib_networking = callPackage ../development/libraries/glib-networking {};
 
-  atk = callPackage ../development/libraries/atk/2.2.x.nix { };
+  atk = callPackage ../development/libraries/atk/2.4.x.nix { };
 
   atkmm = callPackage ../development/libraries/atkmm/2.22.x.nix { };
 
   cairo = callPackage ../development/libraries/cairo { };
 
-  pango = callPackage ../development/libraries/pango/1.29.x.nix { };
+  pango = callPackage ../development/libraries/pango/1.30.x.nix { };
 
   pangomm = callPackage ../development/libraries/pangomm/2.28.x.nix { };
 
-  gdk_pixbuf = callPackage ../development/libraries/gdk-pixbuf/2.24.x.nix { };
+  gdk_pixbuf = callPackage ../development/libraries/gdk-pixbuf/2.26.x.nix { };
 
   gtk2 = callPackage ../development/libraries/gtk+/2.24.x.nix { };
 
