From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Attempt at upgrading to redshift 1.10.
Date: Tue, 27 Jan 2015 22:26:22 +0000
Message-ID: <6008.patch.db3adf863742@nixpkgs.nixlore.dev>
In-Reply-To: <6008@nixpkgs.nixlore.dev>
References: <6008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6008/commits/db3adf863742b74ee63e8eb23a0fa2cea6ba0b36
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 22 +++++++++++----------
 pkgs/top-level/all-packages.nix             |  3 ++-
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 6070c560815d..2305e47a5014 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -1,31 +1,33 @@
-{ fetchurl, stdenv, libX11, libXrandr, libXxf86vm, libxcb, pkgconfig, python
-, randrproto, xcbutil, xf86vidmodeproto, autoconf, automake, gettext, glib
-, GConf, dbus, dbus_glib, makeWrapper, gtk, pygtk, pyxdg, geoclue }:
+{ fetchurl, stdenv, libX11, libXrandr, libXxf86vm, libxcb, pkgconfig, python3
+, randrproto, xcbutil, xf86vidmodeproto, autoconf, automake, libtool, intltool, gettext
+, glib, GConf, dbus, dbus_glib, makeWrapper, geoclue, pygobject3, pyxdg, gtk3 }:
 
 stdenv.mkDerivation rec {
-  version = "1.9.1";
+  version = "1.10";
   name = "redshift-${version}";
   src = fetchurl {
     url = "https://github.com/jonls/redshift/archive/v${version}.tar.gz";
-    sha256 = "0rj7lyg4ikwpk1hr1k2bgk9gjqvvv51z8hydsgpx2k2lqdv6lqri";
+    sha256 = "f7a1ca1eccf662995737e14f894c2b15193923fbbe378d151e346a8013644f16";
   };
 
   buildInputs = [
-    libX11 libXrandr libXxf86vm libxcb pkgconfig python randrproto xcbutil
-    xf86vidmodeproto autoconf automake gettext glib GConf dbus dbus_glib
-    makeWrapper gtk pygtk pyxdg geoclue
+    libX11 libXrandr libXxf86vm libxcb pkgconfig python3 randrproto xcbutil
+    xf86vidmodeproto autoconf automake libtool intltool gettext glib GConf dbus dbus_glib
+    makeWrapper geoclue pygobject3 gtk3
   ];
 
   preConfigure = ''
     ./bootstrap
   '';
 
+  configureFlags = ''--enable-gui=yes'';
+
   preInstall = ''
-    substituteInPlace src/redshift-gtk/redshift-gtk python --replace "/usr/bin/env python" "${python}/bin/${python.executable}"
+    substituteInPlace src/redshift-gtk/redshift-gtk python --replace "/usr/bin/env python3" "${python3}/bin/${python3.executable}"
   '';
 
   postInstall = ''
-    wrapProgram "$out/bin/redshift-gtk" --prefix PYTHONPATH : $PYTHONPATH:${pygtk}/lib/${python.libPrefix}/site-packages/gtk-2.0:${pyxdg}/lib/${python.libPrefix}/site-packages/pyxdg:$out/lib/${python.libPrefix}/site-packages
+    wrapProgram "$out/bin/redshift-gtk" --prefix PYTHONPATH : $PYTHONPATH:${pygobject3}/lib/${python3.libPrefix}/site-packages/gi:${pyxdg}/lib/${python3.libPrefix}/site-packages/pyxdg:$out/lib/${python3.libPrefix}/site-packages
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90dbe36e1008..2be01649ef19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12801,7 +12801,8 @@ let
     inherit (xorg) libX11 libXrandr libxcb randrproto libXxf86vm
       xf86vidmodeproto;
     inherit (gnome) GConf;
-    inherit (pythonPackages) pyxdg;
+    inherit (python3Packages) pyxdg;
+    inherit (python3Packages) pygobject3;
     geoclue = geoclue2;
   };
 
