From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/73] fix: rename cinnamon to cinnamon-common
Date: Tue, 26 Nov 2019 03:10:50 +0000
Message-ID: <74242.patch.1ddc6da1d3ba@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/1ddc6da1d3baad6865f93a286ab4504aa21a9a34
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |  2 +-
 .../cinnamon/cinnamon-common/default.nix      | 33 +++++++++++++++++++
 pkgs/desktops/cinnamon/cinnamon/default.nix   | 33 -------------------
 pkgs/desktops/cinnamon/default.nix            |  2 +-
 4 files changed, 35 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-common/default.nix
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 219084418623..c314030c32a4 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -20,7 +20,7 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = with pkgs.cinnamon // pkgs; [
-      cinnamon # common-files
+      cinnamon-common # common-files
       cinnamon-session
       cinnamon-desktop
     ];
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
new file mode 100644
index 000000000000..2bfb3897414d
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -0,0 +1,33 @@
+{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2, gnome2 }:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-common";
+  version = "4.4.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon";
+    rev = version;
+    sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
+  };
+
+  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
+  nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc ];
+
+  preConfigurePhases = "confFixPhase";
+
+  confFixPhase = ''
+    patchShebangs ./autogen.sh
+    '';
+
+  autoreconfPhase = ''
+    GTK_DOC_CHECK=false NOCONFIGURE=1 bash ./autogen.sh
+    '';
+
+  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" "--enable-gtk-doc=no" ];
+
+  postPatch = ''
+    substituteInPlace src/Makefile.am \
+      --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
+  '';
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
deleted file mode 100644
index 043b28760022..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2, gnome2 }:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon";
-  version = "4.4.1";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
-  };
-
-  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
-  nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc ];
-
-  preConfigurePhases = "confFixPhase";
-
-  confFixPhase = ''
-    patchShebangs ./autogen.sh
-    '';
-
-  autoreconfPhase = ''
-    GTK_DOC_CHECK=false NOCONFIGURE=1 bash ./autogen.sh
-    '';
-
-  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" "--enable-gtk-doc=no" ];
-
-  postPatch = ''
-    substituteInPlace src/Makefile.am \
-      --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
-  '';
-}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 51aefce88884..49f15f65a26f 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -5,7 +5,7 @@ let
 
   self = rec {
 
-    cinnamon = callPackage ./cinnamon { };
+    cinnamon-common = callPackage ./cinnamon-common { };
     cinnamon-control-center = callPackage ./cinnamon-control-center { };
     cinnamon-desktop = callPackage ./cinnamon-desktop { };
     cinnamon-translations = callPackage ./cinnamon-translations { };
