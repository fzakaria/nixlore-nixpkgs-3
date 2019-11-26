From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/73] fix: nixos style
Date: Tue, 26 Nov 2019 03:10:47 +0000
Message-ID: <74242.patch.f540f43381c2@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/f540f43381c2b4b27b7b2327f38aa09e79c0e1df
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon-control-center/default.nix       | 10 ++--
 .../cinnamon/cinnamon-desktop/default.nix     | 10 ++--
 .../cinnamon/cinnamon-menus/default.nix       |  4 +-
 .../cinnamon/cinnamon-session/default.nix     |  4 +-
 .../cinnamon-settings-daemon/default.nix      |  4 +-
 .../cinnamon-translations/default.nix         |  4 +-
 pkgs/desktops/cinnamon/cinnamon/default.nix   | 11 +----
 .../cinnamon/cinnamon/disable-docs.patch      | 48 -------------------
 pkgs/desktops/cinnamon/cjs/default.nix        |  4 +-
 pkgs/desktops/cinnamon/muffin/default.nix     |  4 +-
 pkgs/desktops/cinnamon/xapps/default.nix      |  4 +-
 11 files changed, 26 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon/disable-docs.patch

diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index 22af8a4a5dac..9ca830799a48 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "1rxm5n2prh182rxvjs7psxgjddikrjr8492j22060gmyvq55n7kc";
   };
 
@@ -62,11 +62,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig autoreconfHook wrapGAppsHook gettext /*gnome_common*/ intltool libxslt libtool ];
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = "http://cinnamon.linuxmint.com";
     description = "Cinnamon control center" ;
 
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mkg20001 ];
   };
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index 6ad2433aba79..b655a20d8718 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "0bjqv3n417azjs2m1hlml6kw0rkax2fr22ym12n4l55fx3kl60p9";
   };
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     patchShebangs install-scripts/meson_install_schemas.py
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = "http://cinnamon.linuxmint.com";
     description = "Library and data for various Cinnamon modules";
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
        gtk-doc.
     '';
 
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mkg20001 ];
   };
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
index c581e52b5723..ace2d81d90d9 100644
--- a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "0q4qj28swi2y93fj7pfil68l2cf9gmhbk6jmr8d70l54xf7sigsh";
   };
 
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
index d1f30e22992a..75611977f281 100644
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
   };
 
diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
index 98e5299c58b9..cfd988467482 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "1jfhjizifm2pkf66jggvdvxlsmq1jhzphpa5m8q1kybva57nxnms";
   };
 
diff --git a/pkgs/desktops/cinnamon/cinnamon-translations/default.nix b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
index de9a7f298bb6..f88d8e146b43 100644
--- a/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
@@ -5,8 +5,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "0hh6shfj7vc1mw814l38cakfmh135ba8j604h1rmx4zwspwgvgzh";
   };
 
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
index 0436b7097505..043b28760022 100644
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -6,13 +6,11 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
   };
 
-  # patches = [ ./disable-docs.patch ];
-
   buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc ];
 
@@ -28,11 +26,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" "--enable-gtk-doc=no" ];
 
-  # Run intltoolize to create po/Makefile.in.in
-  preConfigure = ''
-    intltoolize
-  '';
-
   postPatch = ''
     substituteInPlace src/Makefile.am \
       --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
diff --git a/pkgs/desktops/cinnamon/cinnamon/disable-docs.patch b/pkgs/desktops/cinnamon/cinnamon/disable-docs.patch
deleted file mode 100644
index 6f479eaa73d1..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon/disable-docs.patch
+++ /dev/null
@@ -1,48 +0,0 @@
---- a/configure.ac
-+++ b/configure.ac
-@@ -146,12 +146,6 @@
- m4_ifdef([AX_COMPILER_FLAGS],
-          [AX_COMPILER_FLAGS([WARN_CFLAGS],[WARN_LDFLAGS])])
- 
--AC_ARG_ENABLE([gtk-doc],
--  AC_HELP_STRING([--enable-gtk-doc],
--                 [use gtk-doc to build documentation [[default=yes]]]),,
--  enable_gtk_doc=yes)
--
--
- AC_MSG_CHECKING([location of system Certificate Authority list])
- AC_ARG_WITH(ca-certificates,
-             [AC_HELP_STRING([--with-ca-certificates=@<:@path@:>@],
-@@ -177,20 +171,10 @@
- fi
- AC_SUBST(CINNAMON_SYSTEM_CA_FILE,["$with_ca_certificates"])
- 
--GTK_DOC_CHECK([1.15], [--flavour no-tmpl])
- AC_CONFIG_FILES([
-   Makefile
-   data/Makefile
-   data/icons/Makefile
--  docs/Makefile
--  docs/reference/Makefile
--  docs/reference/cinnamon/Makefile
--  docs/reference/cinnamon/cinnamon-docs.sgml
--  docs/reference/cinnamon-js/Makefile
--  docs/reference/cinnamon-tutorials/Makefile
--  docs/reference/cinnamon-tutorials/cinnamon-tutorials-docs.sgml
--  docs/reference/st/Makefile
--  docs/reference/st/cinnamon-st-docs.sgml
-   js/Makefile
-   js/misc/config.js
-   src/Makefile
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -1,7 +1,7 @@
- # Point to our macro directory and pick up user flags from the environment
- ACLOCAL_AMFLAGS  = -I m4 ${ACLOCAL_FLAGS}
- 
--SUBDIRS = data js src tests po man files docs
-+SUBDIRS = data js src tests po man files
- 
- EXTRA_DIST =		\
- 	.project	\
-
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index bc52eb9998e8..bdbc3b86336c 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "0q5h2pbwysc6hwq5js3lwi6zn7i5qjjy070ynfhfn3z69lw5iz2d";
   };
 
diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
index 8d34ebc79053..7c7aed549ae6 100644
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "1aijl08pmjc79g76y0f36b04ia45bszw1r4lsnpjbbi72nabj2v1";
   };
 
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
index 5c4c28509428..dc10bd5b985e 100644
--- a/pkgs/desktops/cinnamon/xapps/default.nix
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "1lxjdr4g9j4y9ssjzgnim611vbq09w9bm3rkk4f28hm12da26jzq";
   };
 
