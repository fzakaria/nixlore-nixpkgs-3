From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3: add flashback support
Date: Mon, 12 Jun 2017 11:49:59 +0000
Message-ID: <26528.patch.6c801e1c8eb8@nixpkgs.nixlore.dev>
In-Reply-To: <26528@nixpkgs.nixlore.dev>
References: <26528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26528/commits/6c801e1c8eb8b30d8315d4e00c3b36bd9bdcbabd
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome3.nix  | 76 +++++++++++--------
 pkgs/desktops/gnome-3/3.22/default.nix        | 11 +++
 .../3.22/misc/gnome-flashback/default.nix     | 27 +++++++
 .../gnome-3/3.22/misc/gnome-flashback/src.nix | 10 +++
 .../gnome-3/3.22/misc/gnome-panel/default.nix | 20 +++++
 .../gnome-3/3.22/misc/gnome-panel/src.nix     | 10 +++
 .../gnome-3/3.22/misc/metacity/default.nix    | 20 +++++
 .../gnome-3/3.22/misc/metacity/src.nix        | 10 +++
 8 files changed, 151 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/default.nix
 create mode 100644 pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/src.nix
 create mode 100644 pkgs/desktops/gnome-3/3.22/misc/gnome-panel/default.nix
 create mode 100644 pkgs/desktops/gnome-3/3.22/misc/gnome-panel/src.nix
 create mode 100644 pkgs/desktops/gnome-3/3.22/misc/metacity/default.nix
 create mode 100644 pkgs/desktops/gnome-3/3.22/misc/metacity/src.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 5f99c2bcf1f1..81d7791be24e 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -77,6 +77,8 @@ in {
       };
 
       debug = mkEnableOption "gnome-session debug messages";
+
+      enableFlashback = mkEnableOption "Enable GNOME flashback support.";
     };
 
     environment.gnome3.packageSet = mkOption {
@@ -131,48 +133,55 @@ in {
 
     fonts.fonts = [ pkgs.dejavu_fonts pkgs.cantarell_fonts ];
 
-    services.xserver.desktopManager.session = singleton
-      { name = "gnome3";
-        bgSupport = true;
-        start = ''
-          # Set GTK_DATA_PREFIX so that GTK+ can find the themes
-          export GTK_DATA_PREFIX=${config.system.path}
+    services.xserver.desktopManager.session =
+      let mkGnomeSession = name: exec:
+        { name = "gnome3";
+          bgSupport = true;
+          start = ''
+            # Set GTK_DATA_PREFIX so that GTK+ can find the themes
+            export GTK_DATA_PREFIX=${config.system.path}
 
-          # find theme engines
-          export GTK_PATH=${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0
+            # find theme engines
+            export GTK_PATH=${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0
 
-          export XDG_MENU_PREFIX=gnome
+            export XDG_MENU_PREFIX=gnome
 
-          ${concatMapStrings (p: ''
-            if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
-              export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
-            fi
+            ${concatMapStrings (p: ''
+              if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
+                export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
+              fi
 
-            if [ -d "${p}/lib/girepository-1.0" ]; then
-              export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
-              export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
-            fi
-          '') cfg.sessionPath}
+              if [ -d "${p}/lib/girepository-1.0" ]; then
+                export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
+                export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
+              fi
+            '') cfg.sessionPath}
 
-          # Override default mimeapps
-          export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${mimeAppsList}/share
+            # Override default mimeapps
+            export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${mimeAppsList}/share
 
-          # Override gsettings-desktop-schema
-          export XDG_DATA_DIRS=${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides''${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
+            # Override gsettings-desktop-schema
+            export XDG_DATA_DIRS=${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides''${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
 
-          # Let nautilus find extensions
-          export NAUTILUS_EXTENSION_DIR=${config.system.path}/lib/nautilus/extensions-3.0/
+            # Let nautilus find extensions
+            export NAUTILUS_EXTENSION_DIR=${config.system.path}/lib/nautilus/extensions-3.0/
 
-          # Find the mouse
-          export XCURSOR_PATH=~/.icons:${config.system.path}/share/icons
+            # Find the mouse
+            export XCURSOR_PATH=~/.icons:${config.system.path}/share/icons
 
-          # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
-          ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update
+            # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
+            ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update
 
-          ${gnome3.gnome_session}/bin/gnome-session ${optionalString cfg.debug "--debug"} &
-          waitPID=$!
-        '';
-      };
+            ${exec}
+            waitPID=$!
+          '';
+        };
+      in
+      singleton (mkGnomeSession "gnome3" "${gnome3.gnome_session}/bin/gnome-session ${optionalString cfg.debug "--debug"} &")
+      ++ optionals cfg.enableFlashback
+        [ (mkGnomeSession "gnome3-flashback-metacity" "metacity; ${gnome3.gnome-flashback}/libexec/gnome-flashback-metacity &")
+          (mkGnomeSession "gnome3-flashback-compiz" "compiz; ${gnome3.gnome-flashback}/libexec/gnome-flashback-compiz &")
+        ];
 
     services.xserver.updateDbusEnvironment = true;
 
@@ -180,7 +189,8 @@ in {
                                                 "${gnome3.glib_networking.out}/lib/gio/modules"
                                                 "${gnome3.gvfs}/lib/gio/modules" ];
     environment.systemPackages = gnome3.corePackages ++ cfg.sessionPath
-      ++ (removePackagesByName gnome3.optionalPackages config.environment.gnome3.excludePackages);
+      ++ (removePackagesByName gnome3.optionalPackages config.environment.gnome3.excludePackages)
+      ++ optionals cfg.enableFlashback gnome3.flashbackPackages;
 
     # Use the correct gnome3 packageSet
     networking.networkmanager.basePackages =
diff --git a/pkgs/desktops/gnome-3/3.22/default.nix b/pkgs/desktops/gnome-3/3.22/default.nix
index b1293cb47ba9..7e67232fcb1e 100644
--- a/pkgs/desktops/gnome-3/3.22/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/default.nix
@@ -45,6 +45,11 @@ let
     hitori gnome-taquin
   ];
 
+
+  flashbackPackages = with gnome3; [
+    gnome-flashback gnome-panel metacity
+  ];
+
   inherit (pkgs) glib gtk2 webkitgtk216x gtk3 gtkmm3 libcanberra_gtk2
     clutter clutter-gst clutter_gtk cogl gtkvnc;
   inherit (pkgs.gnome2) ORBit2;
@@ -398,6 +403,12 @@ let
 
   gnome-packagekit = callPackage ./misc/gnome-packagekit { };
 
+  gnome-flashback = callPackage ./misc/gnome-flashback { };
+
+  gnome-panel = callPackage ./misc/gnome-panel { };
+
+  metacity = callPackage ./misc/metacity { };
+
     };
   in self; # pkgsFun
 
diff --git a/pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/default.nix
new file mode 100644
index 000000000000..840e1eb75009
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, intltool, fetchurl, pkgconfig, glib, gtk, gnome3, upower, ibus, xkeyboard_config, libxkbfile, polkit, libpulseaudio, libcanberra_gtk3, gettext }:
+
+stdenv.mkDerivation rec {
+  inherit (import ./src.nix fetchurl) name src;
+
+  doCheck = true;
+
+  buildInputs = with gnome3;
+    [ pkgconfig glib gtk gsettings_desktop_schemas gettext
+      gnome-bluetooth gnome_desktop upower ibus xkeyboard_config libxkbfile polkit libpulseaudio
+      libcanberra_gtk3 ];
+
+  propagatedBuildInputs = with gnome3;
+    [ gnome_settings_daemon gnome_session gnome-panel metacity ];
+
+  NIX_CFLAGS_COMPILE = "-I${gnome3.glib.dev}/include/gio-unix-2.0";
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Projects/GnomeFlashback;
+    description = "GNOME 2.x-like session for GNOME 3";
+    maintainers = gnome3.maintainers;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/src.nix b/pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/src.nix
new file mode 100644
index 000000000000..da4c7a8e5182
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/misc/gnome-flashback/src.nix
@@ -0,0 +1,10 @@
+# Autogenerated by maintainers/scripts/gnome.sh update
+
+fetchurl: {
+  name = "gnome-flashback-3.22.1";
+
+  src = fetchurl {
+    url = mirror://gnome/sources/gnome-flashback/3.22/gnome-flashback-3.22.1.tar.xz;
+    sha256 = "f1f5477d1ef95e0bfca424879fc38193e5be1f67a157cafb644bd3b3d18f3531";
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.22/misc/gnome-panel/default.nix b/pkgs/desktops/gnome-3/3.22/misc/gnome-panel/default.nix
new file mode 100644
index 000000000000..9b27ce8b671e
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/misc/gnome-panel/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, intltool, fetchurl, pkgconfig, glib, gtk, gnome3, python, libwnck3, librsvg, polkit, itstool }:
+
+stdenv.mkDerivation rec {
+  inherit (import ./src.nix fetchurl) name src;
+
+  doCheck = true;
+
+  buildInputs = with gnome3;
+    [ pkgconfig glib gtk intltool python gnome_desktop gdm dconf gnome-menus libwnck3 libgweather librsvg polkit itstool ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Projects/GnomePanel;
+    description = "Gnome Panel is a component that is part of GnomeFlashback and provides panels and default applets for the desktop.";
+    maintainers = gnome3.maintainers;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.22/misc/gnome-panel/src.nix b/pkgs/desktops/gnome-3/3.22/misc/gnome-panel/src.nix
new file mode 100644
index 000000000000..1bae341f5d9c
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/misc/gnome-panel/src.nix
@@ -0,0 +1,10 @@
+# Autogenerated by maintainers/scripts/gnome.sh update
+
+fetchurl: {
+  name = "gnome-panel-3.22.0";
+
+  src = fetchurl {
+    url = mirror://gnome/sources/gnome-panel/3.22/gnome-panel-3.22.0.tar.xz;
+    sha256 = "978f8332b4e8cf9450c3f7a858e99e9a7103a1606d700cec965d641c13427c90";
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.22/misc/metacity/default.nix b/pkgs/desktops/gnome-3/3.22/misc/metacity/default.nix
new file mode 100644
index 000000000000..e35567dce800
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/misc/metacity/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, intltool, fetchurl, pkgconfig, glib, gtk, gnome3, libcanberra_gtk3, libstartup_notification, libgtop, gettext }:
+
+stdenv.mkDerivation rec {
+  inherit (import ./src.nix fetchurl) name src;
+
+  doCheck = true;
+
+  buildInputs = with gnome3;
+    [ pkgconfig glib gtk gsettings_desktop_schemas libcanberra_gtk3 zenity libstartup_notification libgtop gettext ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Projects/Metacity;
+    description = "Metacity is the Gtk+3-based window manager used in Gnome Flashback.";
+    maintainers = gnome3.maintainers;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.22/misc/metacity/src.nix b/pkgs/desktops/gnome-3/3.22/misc/metacity/src.nix
new file mode 100644
index 000000000000..ea1491aa8ee5
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/misc/metacity/src.nix
@@ -0,0 +1,10 @@
+# Autogenerated by maintainers/scripts/gnome.sh update
+
+fetchurl: {
+  name = "metacity-3.22.1";
+
+  src = fetchurl {
+    url = mirror://gnome/sources/metacity/3.22/metacity-3.22.1.tar.xz;
+    sha256 = "d27d91864d8ba7294f6a093427ad16b20b1d834f4e23c9619bbeee6e641b5d87";
+  };
+}
