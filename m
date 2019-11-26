From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/73] refactor: move cinnamon new into cinnamon target
Date: Tue, 26 Nov 2019 03:10:20 +0000
Message-ID: <74242.patch.2d32d112a1d8@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/2d32d112a1d8eb2067e8441317fb4c0b995944ca
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-desktop/default.nix     | 21 ++++++++
 .../cinnamon/cinnamon-menus/default.nix       | 21 ++++++++
 .../cinnamon/cinnamon-session/default.nix     | 39 ++++++++++++++
 .../cinnamon-settings-daemon/default.nix      | 24 +++++++++
 pkgs/desktops/cinnamon/cinnamon/default.nix   | 30 +++++++++++
 .../cinnamon/cinnamon/disable-docs.patch      | 48 +++++++++++++++++
 pkgs/desktops/cinnamon/cjs/default.nix        | 16 ++++++
 pkgs/desktops/cinnamon/default.nix            | 25 +++++----
 pkgs/desktops/cinnamon/muffin/default.nix     | 18 +++++++
 .../cinnamon/muffin/disable-docs.patch        | 51 +++++++++++++++++++
 pkgs/desktops/cinnamon/xapps/default.nix      | 31 +++++++++++
 .../desktops/cinnamon/xapps/py-override.patch | 32 ++++++++++++
 .../cinnamon-desktop/default.nix              | 21 --------
 .../nixos-cinnamon/cinnamon-menus/default.nix | 21 --------
 .../cinnamon-session/default.nix              | 39 --------------
 .../cinnamon-settings-daemon/default.nix      | 24 ---------
 .../nixos-cinnamon/cinnamon/default.nix       | 30 -----------
 .../cinnamon/disable-docs.patch               | 48 -----------------
 pkgs/desktops/nixos-cinnamon/cjs/default.nix  | 16 ------
 .../nixos-cinnamon/muffin/default.nix         | 18 -------
 .../nixos-cinnamon/muffin/disable-docs.patch  | 51 -------------------
 .../desktops/nixos-cinnamon/xapps/default.nix | 31 -----------
 .../nixos-cinnamon/xapps/py-override.patch    | 32 ------------
 23 files changed, 347 insertions(+), 340 deletions(-)
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-menus/default.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-session/default.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon/default.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon/disable-docs.patch
 create mode 100644 pkgs/desktops/cinnamon/cjs/default.nix
 create mode 100644 pkgs/desktops/cinnamon/muffin/default.nix
 create mode 100644 pkgs/desktops/cinnamon/muffin/disable-docs.patch
 create mode 100644 pkgs/desktops/cinnamon/xapps/default.nix
 create mode 100644 pkgs/desktops/cinnamon/xapps/py-override.patch
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch
 delete mode 100644 pkgs/desktops/nixos-cinnamon/cjs/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/muffin/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch
 delete mode 100644 pkgs/desktops/nixos-cinnamon/xapps/default.nix
 delete mode 100644 pkgs/desktops/nixos-cinnamon/xapps/py-override.patch

diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
new file mode 100644
index 000000000000..c07714bcd171
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -0,0 +1,21 @@
+{ fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-desktop";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon-desktop";
+    rev = "${version}";
+    sha256 = "0bjqv3n417azjs2m1hlml6kw0rkax2fr22ym12n4l55fx3kl60p9";
+  };
+
+  buildInputs = [ gdk_pixbuf gobjectIntrospection gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
+  nativeBuildInputs = [ meson ninja python3 ];
+
+  postPatch = ''
+    chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
+    patchShebangs install-scripts/meson_install_schemas.py
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
new file mode 100644
index 000000000000..3929223ebcdd
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
@@ -0,0 +1,21 @@
+{ fetchFromGitHub, glib, gobjectIntrospection, meson, ninja, pkgconfig, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-menus";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon-menus";
+    rev = "${version}";
+    sha256 = "0x7zwymyk72wv1g142iyva0bnz6fgyn32zzlxkcnxwbsr71q7fi7";
+  };
+
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  buildInputs = [ glib gobjectIntrospection pkgconfig ];
+  nativeBuildInputs = [ meson ninja ];
+
+  postPatch = ''
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
new file mode 100644
index 000000000000..758f11992a07
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -0,0 +1,39 @@
+{ cinnamon-desktop, cinnamon-settings-daemon, dbus-glib, docbook_xsl, docbook_xml_dtd_412, fetchFromGitHub, gconf, glib, gsettings_desktop_schemas, gtk3, libcanberra, libxslt, makeWrapper, meson, ninja, pkgconfig, python3, stdenv, systemd, wrapGAppsHook, xapps, xmlto, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-session";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon-session";
+    rev = "${version}";
+    sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
+  };
+
+  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 gconf glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans ];
+  nativeBuildInputs = [ meson ninja wrapGAppsHook ];
+
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+  configureFlags = "--enable-systemd";
+
+  postPatch = ''
+    chmod +x data/meson_install_schemas.py # patchShebangs requires executable file
+    patchShebangs data/meson_install_schemas.py
+
+    substituteInPlace cinnamon-session/meson.build \
+      --replace "# elogind" "dbus_glib"
+
+    sed -i "51i dbus_glib = dependency('dbus-glib-1')" meson.build
+  '';
+
+  postFixUp = ''
+    for f in "$out/bin/"*; do
+      wrapProgram "$f" \
+        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
+        --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
+        --suffix XDG_DATA_DIRS : "${cinnamon-desktop}/share" \
+        --suffix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
+    done
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
new file mode 100644
index 000000000000..ba1c04fc60c9
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
@@ -0,0 +1,24 @@
+{ autoconf-archive, autoreconfHook, cinnamon-desktop, colord, fetchFromGitHub, glib, gsettings_desktop_schemas, gtk3, intltool, lcms2, libcanberra, libcanberra_gtk3, libgnomekbd, libnotify, libxklavier, makeWrapper, pkgconfig, pulseaudio, stdenv, systemd, upower }:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-settings-daemon";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon-settings-daemon";
+    rev = "${version}";
+    sha256 = "1jfhjizifm2pkf66jggvdvxlsmq1jhzphpa5m8q1kybva57nxnms";
+  };
+
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  buildInputs = [ autoconf-archive cinnamon-desktop colord gtk3 glib gsettings_desktop_schemas intltool lcms2 libcanberra libcanberra_gtk3 libgnomekbd libnotify libxklavier makeWrapper pkgconfig pulseaudio systemd upower ];
+  nativeBuildInputs = [ autoreconfHook ];
+
+  postFixup  = ''
+    for f in "$out/libexec/"*; do
+      wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+    done
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
new file mode 100644
index 000000000000..6861a182e8cb
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -0,0 +1,30 @@
+{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon";
+  version = "4.2.2";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon";
+    rev = "${version}";
+    sha256 = "1lhqvj2jy4zq3kpv4m8nvxj6w5h61i3gb934fdi04scqwwyxsny7";
+  };
+
+  patches = [ ./disable-docs.patch ];
+
+  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 intltool json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit ];
+  nativeBuildInputs = [ autoreconfHook ];
+
+  configureFlags = "--disable-static --with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  # Run intltoolize to create po/Makefile.in.in
+  preConfigure = ''
+    intltoolize
+  '';
+
+  postPatch = ''
+    substituteInPlace src/Makefile.am \
+      --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon/disable-docs.patch b/pkgs/desktops/cinnamon/cinnamon/disable-docs.patch
new file mode 100644
index 000000000000..6f479eaa73d1
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon/disable-docs.patch
@@ -0,0 +1,48 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -146,12 +146,6 @@
+ m4_ifdef([AX_COMPILER_FLAGS],
+          [AX_COMPILER_FLAGS([WARN_CFLAGS],[WARN_LDFLAGS])])
+ 
+-AC_ARG_ENABLE([gtk-doc],
+-  AC_HELP_STRING([--enable-gtk-doc],
+-                 [use gtk-doc to build documentation [[default=yes]]]),,
+-  enable_gtk_doc=yes)
+-
+-
+ AC_MSG_CHECKING([location of system Certificate Authority list])
+ AC_ARG_WITH(ca-certificates,
+             [AC_HELP_STRING([--with-ca-certificates=@<:@path@:>@],
+@@ -177,20 +171,10 @@
+ fi
+ AC_SUBST(CINNAMON_SYSTEM_CA_FILE,["$with_ca_certificates"])
+ 
+-GTK_DOC_CHECK([1.15], [--flavour no-tmpl])
+ AC_CONFIG_FILES([
+   Makefile
+   data/Makefile
+   data/icons/Makefile
+-  docs/Makefile
+-  docs/reference/Makefile
+-  docs/reference/cinnamon/Makefile
+-  docs/reference/cinnamon/cinnamon-docs.sgml
+-  docs/reference/cinnamon-js/Makefile
+-  docs/reference/cinnamon-tutorials/Makefile
+-  docs/reference/cinnamon-tutorials/cinnamon-tutorials-docs.sgml
+-  docs/reference/st/Makefile
+-  docs/reference/st/cinnamon-st-docs.sgml
+   js/Makefile
+   js/misc/config.js
+   src/Makefile
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -1,7 +1,7 @@
+ # Point to our macro directory and pick up user flags from the environment
+ ACLOCAL_AMFLAGS  = -I m4 ${ACLOCAL_FLAGS}
+ 
+-SUBDIRS = data js src tests po man files docs
++SUBDIRS = data js src tests po man files
+ 
+ EXTRA_DIST =		\
+ 	.project	\
+
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
new file mode 100644
index 000000000000..cb6d27b39742
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -0,0 +1,16 @@
+{ autoconf-archive, autoreconfHook, dbus_glib, fetchFromGitHub, gobjectIntrospection, pkgconfig, spidermonkey_52, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "cjs";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cjs";
+    rev = "${version}";
+    sha256 = "1yvzvfm1z0d8ca9vk9s0gbsir0ln7mcmlbczf0hh8vzpsg7m1zk5";
+  };
+
+  buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_52 ];
+  nativeBuildInputs = [ autoreconfHook ];
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 20a878435821..c69821accd32 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -5,15 +5,22 @@ let
 
   self = rec {
 
-
-
-    basePackages = [
-
-    ];
-
-    extraPackages = [
-
-    ];
+    cinnamon = callPackage ./cinnamon { };
+    cinnamon-desktop = callPackage ./cinnamon-desktop { };
+    cinnamon-menus = callPackage ./cinnamon-menus { };
+    cinnamon-session = callPackage ./cinnamon-session { gconf = super.gnome2.GConf; };
+    cinnamon-settings-daemon = callPackage ./cinnamon-settings-daemon { };
+    cjs = callPackage ./cjs { };
+    muffin = callPackage ./muffin { };
+    xapps = callPackage ./xapps { };
+
+    # basePackages = [
+    #
+    #];
+
+    #extraPackages = [
+    #
+    #];
 
   };
 
diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
new file mode 100644
index 000000000000..73727f0f7e26
--- /dev/null
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -0,0 +1,18 @@
+{ autoreconfHook, cinnamon-desktop, fetchFromGitHub, glib, gnome3, gnome-doc-utils, gobjectIntrospection, gtk3, intltool, json-glib, libinput, libstartup_notification, libxkbcommon, libXtst, pkgconfig, stdenv, udev, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "muffin";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "muffin";
+    rev = "${version}";
+    sha256 = "07z36hir0kahifmvv3kpjb7bbjz1xwkp7rgrzl84fj5bgczsydf6";
+  };
+
+  patches = [ ./disable-docs.patch ];
+
+  buildInputs = [ cinnamon-desktop glib gobjectIntrospection gtk3 gnome3.zenity gnome-doc-utils intltool json-glib libinput libstartup_notification libxkbcommon libXtst pkgconfig udev xorg.xkeyboardconfig xorg.libxkbfile ];
+  nativeBuildInputs = [ autoreconfHook ];
+}
diff --git a/pkgs/desktops/cinnamon/muffin/disable-docs.patch b/pkgs/desktops/cinnamon/muffin/disable-docs.patch
new file mode 100644
index 000000000000..06447f0c82a5
--- /dev/null
+++ b/pkgs/desktops/cinnamon/muffin/disable-docs.patch
@@ -0,0 +1,51 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -136,11 +136,6 @@
+     AC_DEFINE(WITH_VERBOSE_MODE,1,[Build with verbose mode support])
+ fi
+ 
+-AC_ARG_ENABLE([gtk-doc],
+-  AC_HELP_STRING([--enable-gtk-doc],
+-                 [use gtk-doc to build documentation [[default=yes]]]),,
+-  enable_gtk_doc=yes)
+-
+ # prefixes for fixing gtk-doc references
+ CAIRO_PREFIX="`$PKG_CONFIG --variable=prefix cairo`"
+ GLIB_PREFIX="`$PKG_CONFIG --variable=prefix glib-2.0`"
+@@ -465,8 +460,6 @@
+ # Use gnome-doc-utils:
+ GNOME_DOC_INIT([0.8.0])
+ 
+-GTK_DOC_CHECK([1.15], [--flavour no-tmpl])
+-
+ AC_CHECK_DECL([GL_EXT_x11_sync_object],
+               [],
+               [AC_MSG_ERROR([GL_EXT_x11_sync_object definition not found, please update your GL headers])],
+@@ -484,15 +477,6 @@
+ AC_CONFIG_FILES([
+ Makefile
+ data/Makefile
+-doc/Makefile
+-doc/man/Makefile
+-doc/reference/Makefile
+-doc/reference/muffin/Makefile
+-doc/reference/muffin/muffin-docs.sgml
+-doc/reference/clutter/Makefile
+-doc/reference/clutter/clutter-docs.xml
+-doc/reference/cogl/Makefile
+-doc/reference/cogl/cogl-docs.xml
+ src/Makefile
+ src/wm-tester/Makefile
+ src/libmuffin.pc
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -1,8 +1,6 @@
+ 
+-SUBDIRS=cogl clutter src po doc data
++SUBDIRS=cogl clutter src po data
+ 
+ EXTRA_DIST = HACKING MAINTAINERS rationales.txt
+ 
+-DISTCHECK_CONFIGURE_FLAGS = --enable-gtk-doc
+-
+ DISTCLEANFILES = intltool-extract intltool-merge intltool-update po/stamp-it po/.intltool-merge-cache
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
new file mode 100644
index 000000000000..10ce3fcd2fc4
--- /dev/null
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -0,0 +1,31 @@
+{ fetchFromGitHub, glib, gobjectIntrospection, gtk3, libgnomekbd, libxklavier, meson, ninja, pkgconfig, python3, python3Packages, stdenv, vala }:
+
+stdenv.mkDerivation rec {
+  pname = "xapps";
+  version = "1.4.7";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "xapps";
+    rev = "${version}";
+    sha256 = "0q0gjri9vqiz7aypnm7s48hq27s3619jmw6vxlf3rnn62viczp7q";
+  };
+
+  patches = [ ./py-override.patch ];
+
+  buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];
+  nativeBuildInputs = [ meson ninja python3 ];
+
+   mesonFlags = [
+    "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
+   ];
+
+  postPatch = ''
+    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
+
+    patchShebangs schemas/meson_install_schemas.py
+
+    substituteInPlace files/meson.build \
+      --replace "'/'" "'$prefix/'"
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/xapps/py-override.patch b/pkgs/desktops/cinnamon/xapps/py-override.patch
new file mode 100644
index 000000000000..7e4e1731d973
--- /dev/null
+++ b/pkgs/desktops/cinnamon/xapps/py-override.patch
@@ -0,0 +1,32 @@
+--- a/pygobject/meson.build
++++ b/pygobject/meson.build
+@@ -3,14 +3,7 @@
+     required: true,
+ )
+ 
+-foreach exec : ['python2', 'python3']
+-    r = run_command(exec, '-c', 'import gi;print(gi._overridesdir)')
+-
+-    if r.returncode() == 0
+-        override_dir = r.stdout().strip()
+-        install_data(['XApp.py'],
+-            install_dir: override_dir
+-        )
+-    endif
+-endforeach
+-
++override_dir = get_option('py-overrides-dir')
++install_data(['XApp.py'],
++    install_dir: override_dir
++)
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -8,3 +8,8 @@
+     value : false,
+     description: 'Show build warnings for deprecations'
+ )
++option('py-overrides-dir',
++    type : 'string',
++    value : '',
++    description: 'Path to pygobject overrides directory'
++)
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix
deleted file mode 100644
index c07714bcd171..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg }:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon-desktop";
-  version = "4.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon-desktop";
-    rev = "${version}";
-    sha256 = "0bjqv3n417azjs2m1hlml6kw0rkax2fr22ym12n4l55fx3kl60p9";
-  };
-
-  buildInputs = [ gdk_pixbuf gobjectIntrospection gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
-  nativeBuildInputs = [ meson ninja python3 ];
-
-  postPatch = ''
-    chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
-    patchShebangs install-scripts/meson_install_schemas.py
-  '';
-}
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix
deleted file mode 100644
index 3929223ebcdd..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ fetchFromGitHub, glib, gobjectIntrospection, meson, ninja, pkgconfig, stdenv }:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon-menus";
-  version = "4.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon-menus";
-    rev = "${version}";
-    sha256 = "0x7zwymyk72wv1g142iyva0bnz6fgyn32zzlxkcnxwbsr71q7fi7";
-  };
-
-  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  buildInputs = [ glib gobjectIntrospection pkgconfig ];
-  nativeBuildInputs = [ meson ninja ];
-
-  postPatch = ''
-  '';
-}
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix
deleted file mode 100644
index 758f11992a07..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ cinnamon-desktop, cinnamon-settings-daemon, dbus-glib, docbook_xsl, docbook_xml_dtd_412, fetchFromGitHub, gconf, glib, gsettings_desktop_schemas, gtk3, libcanberra, libxslt, makeWrapper, meson, ninja, pkgconfig, python3, stdenv, systemd, wrapGAppsHook, xapps, xmlto, xorg }:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon-session";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon-session";
-    rev = "${version}";
-    sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
-  };
-
-  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 gconf glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans ];
-  nativeBuildInputs = [ meson ninja wrapGAppsHook ];
-
-  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-  configureFlags = "--enable-systemd";
-
-  postPatch = ''
-    chmod +x data/meson_install_schemas.py # patchShebangs requires executable file
-    patchShebangs data/meson_install_schemas.py
-
-    substituteInPlace cinnamon-session/meson.build \
-      --replace "# elogind" "dbus_glib"
-
-    sed -i "51i dbus_glib = dependency('dbus-glib-1')" meson.build
-  '';
-
-  postFixUp = ''
-    for f in "$out/bin/"*; do
-      wrapProgram "$f" \
-        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-        --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
-        --suffix XDG_DATA_DIRS : "${cinnamon-desktop}/share" \
-        --suffix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
-    done
-  '';
-}
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix
deleted file mode 100644
index ba1c04fc60c9..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ autoconf-archive, autoreconfHook, cinnamon-desktop, colord, fetchFromGitHub, glib, gsettings_desktop_schemas, gtk3, intltool, lcms2, libcanberra, libcanberra_gtk3, libgnomekbd, libnotify, libxklavier, makeWrapper, pkgconfig, pulseaudio, stdenv, systemd, upower }:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon-settings-daemon";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon-settings-daemon";
-    rev = "${version}";
-    sha256 = "1jfhjizifm2pkf66jggvdvxlsmq1jhzphpa5m8q1kybva57nxnms";
-  };
-
-  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  buildInputs = [ autoconf-archive cinnamon-desktop colord gtk3 glib gsettings_desktop_schemas intltool lcms2 libcanberra libcanberra_gtk3 libgnomekbd libnotify libxklavier makeWrapper pkgconfig pulseaudio systemd upower ];
-  nativeBuildInputs = [ autoreconfHook ];
-
-  postFixup  = ''
-    for f in "$out/libexec/"*; do
-      wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
-    done
-  '';
-}
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon/default.nix
deleted file mode 100644
index 6861a182e8cb..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cinnamon/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv }:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon";
-  version = "4.2.2";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon";
-    rev = "${version}";
-    sha256 = "1lhqvj2jy4zq3kpv4m8nvxj6w5h61i3gb934fdi04scqwwyxsny7";
-  };
-
-  patches = [ ./disable-docs.patch ];
-
-  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 intltool json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit ];
-  nativeBuildInputs = [ autoreconfHook ];
-
-  configureFlags = "--disable-static --with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt";
-
-  # Run intltoolize to create po/Makefile.in.in
-  preConfigure = ''
-    intltoolize
-  '';
-
-  postPatch = ''
-    substituteInPlace src/Makefile.am \
-      --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
-  '';
-}
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch b/pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch
deleted file mode 100644
index 6f479eaa73d1..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch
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
diff --git a/pkgs/desktops/nixos-cinnamon/cjs/default.nix b/pkgs/desktops/nixos-cinnamon/cjs/default.nix
deleted file mode 100644
index cb6d27b39742..000000000000
--- a/pkgs/desktops/nixos-cinnamon/cjs/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ autoconf-archive, autoreconfHook, dbus_glib, fetchFromGitHub, gobjectIntrospection, pkgconfig, spidermonkey_52, stdenv }:
-
-stdenv.mkDerivation rec {
-  pname = "cjs";
-  version = "4.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cjs";
-    rev = "${version}";
-    sha256 = "1yvzvfm1z0d8ca9vk9s0gbsir0ln7mcmlbczf0hh8vzpsg7m1zk5";
-  };
-
-  buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_52 ];
-  nativeBuildInputs = [ autoreconfHook ];
-}
diff --git a/pkgs/desktops/nixos-cinnamon/muffin/default.nix b/pkgs/desktops/nixos-cinnamon/muffin/default.nix
deleted file mode 100644
index 73727f0f7e26..000000000000
--- a/pkgs/desktops/nixos-cinnamon/muffin/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ autoreconfHook, cinnamon-desktop, fetchFromGitHub, glib, gnome3, gnome-doc-utils, gobjectIntrospection, gtk3, intltool, json-glib, libinput, libstartup_notification, libxkbcommon, libXtst, pkgconfig, stdenv, udev, xorg }:
-
-stdenv.mkDerivation rec {
-  pname = "muffin";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "muffin";
-    rev = "${version}";
-    sha256 = "07z36hir0kahifmvv3kpjb7bbjz1xwkp7rgrzl84fj5bgczsydf6";
-  };
-
-  patches = [ ./disable-docs.patch ];
-
-  buildInputs = [ cinnamon-desktop glib gobjectIntrospection gtk3 gnome3.zenity gnome-doc-utils intltool json-glib libinput libstartup_notification libxkbcommon libXtst pkgconfig udev xorg.xkeyboardconfig xorg.libxkbfile ];
-  nativeBuildInputs = [ autoreconfHook ];
-}
diff --git a/pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch b/pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch
deleted file mode 100644
index 06447f0c82a5..000000000000
--- a/pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch
+++ /dev/null
@@ -1,51 +0,0 @@
---- a/configure.ac
-+++ b/configure.ac
-@@ -136,11 +136,6 @@
-     AC_DEFINE(WITH_VERBOSE_MODE,1,[Build with verbose mode support])
- fi
- 
--AC_ARG_ENABLE([gtk-doc],
--  AC_HELP_STRING([--enable-gtk-doc],
--                 [use gtk-doc to build documentation [[default=yes]]]),,
--  enable_gtk_doc=yes)
--
- # prefixes for fixing gtk-doc references
- CAIRO_PREFIX="`$PKG_CONFIG --variable=prefix cairo`"
- GLIB_PREFIX="`$PKG_CONFIG --variable=prefix glib-2.0`"
-@@ -465,8 +460,6 @@
- # Use gnome-doc-utils:
- GNOME_DOC_INIT([0.8.0])
- 
--GTK_DOC_CHECK([1.15], [--flavour no-tmpl])
--
- AC_CHECK_DECL([GL_EXT_x11_sync_object],
-               [],
-               [AC_MSG_ERROR([GL_EXT_x11_sync_object definition not found, please update your GL headers])],
-@@ -484,15 +477,6 @@
- AC_CONFIG_FILES([
- Makefile
- data/Makefile
--doc/Makefile
--doc/man/Makefile
--doc/reference/Makefile
--doc/reference/muffin/Makefile
--doc/reference/muffin/muffin-docs.sgml
--doc/reference/clutter/Makefile
--doc/reference/clutter/clutter-docs.xml
--doc/reference/cogl/Makefile
--doc/reference/cogl/cogl-docs.xml
- src/Makefile
- src/wm-tester/Makefile
- src/libmuffin.pc
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -1,8 +1,6 @@
- 
--SUBDIRS=cogl clutter src po doc data
-+SUBDIRS=cogl clutter src po data
- 
- EXTRA_DIST = HACKING MAINTAINERS rationales.txt
- 
--DISTCHECK_CONFIGURE_FLAGS = --enable-gtk-doc
--
- DISTCLEANFILES = intltool-extract intltool-merge intltool-update po/stamp-it po/.intltool-merge-cache
diff --git a/pkgs/desktops/nixos-cinnamon/xapps/default.nix b/pkgs/desktops/nixos-cinnamon/xapps/default.nix
deleted file mode 100644
index 10ce3fcd2fc4..000000000000
--- a/pkgs/desktops/nixos-cinnamon/xapps/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ fetchFromGitHub, glib, gobjectIntrospection, gtk3, libgnomekbd, libxklavier, meson, ninja, pkgconfig, python3, python3Packages, stdenv, vala }:
-
-stdenv.mkDerivation rec {
-  pname = "xapps";
-  version = "1.4.7";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "xapps";
-    rev = "${version}";
-    sha256 = "0q0gjri9vqiz7aypnm7s48hq27s3619jmw6vxlf3rnn62viczp7q";
-  };
-
-  patches = [ ./py-override.patch ];
-
-  buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];
-  nativeBuildInputs = [ meson ninja python3 ];
-
-   mesonFlags = [
-    "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
-   ];
-
-  postPatch = ''
-    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
-
-    patchShebangs schemas/meson_install_schemas.py
-
-    substituteInPlace files/meson.build \
-      --replace "'/'" "'$prefix/'"
-  '';
-}
diff --git a/pkgs/desktops/nixos-cinnamon/xapps/py-override.patch b/pkgs/desktops/nixos-cinnamon/xapps/py-override.patch
deleted file mode 100644
index 7e4e1731d973..000000000000
--- a/pkgs/desktops/nixos-cinnamon/xapps/py-override.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/pygobject/meson.build
-+++ b/pygobject/meson.build
-@@ -3,14 +3,7 @@
-     required: true,
- )
- 
--foreach exec : ['python2', 'python3']
--    r = run_command(exec, '-c', 'import gi;print(gi._overridesdir)')
--
--    if r.returncode() == 0
--        override_dir = r.stdout().strip()
--        install_data(['XApp.py'],
--            install_dir: override_dir
--        )
--    endif
--endforeach
--
-+override_dir = get_option('py-overrides-dir')
-+install_data(['XApp.py'],
-+    install_dir: override_dir
-+)
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -8,3 +8,8 @@
-     value : false,
-     description: 'Show build warnings for deprecations'
- )
-+option('py-overrides-dir',
-+    type : 'string',
-+    value : '',
-+    description: 'Path to pygobject overrides directory'
-+)
