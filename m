From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-desktop: init at 10.2.2
Date: Mon, 04 Jan 2016 23:55:32 +0000
Message-ID: <12150.patch.9afbd9b86e65@nixpkgs.nixlore.dev>
In-Reply-To: <12150@nixpkgs.nixlore.dev>
References: <12150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12150/commits/9afbd9b86e659448782d8c91401273331a4cd471
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  | 64 +++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |  2 +-
 .../services/x11/desktop-managers/gnome3.nix  |  2 +-
 pkgs/desktops/budgie/budgie-desktop.nix       | 60 +++++++++++++++++
 pkgs/desktops/budgie/default.nix              |  4 ++
 pkgs/misc/themes/arc/default.nix              | 11 ++--
 pkgs/misc/themes/moka-icon-theme/default.nix  | 26 ++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 8 files changed, 167 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/budgie.nix
 create mode 100644 pkgs/desktops/budgie/budgie-desktop.nix
 create mode 100644 pkgs/desktops/budgie/default.nix
 create mode 100644 pkgs/misc/themes/moka-icon-theme/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
new file mode 100644
index 000000000000..f14848dd8eff
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -0,0 +1,64 @@
+{ config, lib, pkgs, budgie, ... }:
+
+with lib;
+
+let
+  xcfg = config.services.xserver;
+  cfg = xcfg.desktopManager.budgie;
+  gnome3 = pkgs.gnome3_18;
+in
+{
+  options = {
+    services.xserver.desktopManager.budgie.enable = mkEnableOption "Budgie desktop environment";
+  };
+
+  config = mkIf (xcfg.enable && cfg.enable) {
+
+    security.polkit.enable = true;
+    services.udisks2.enable = true;
+    services.gnome3.gvfs.enable = true;
+    services.gnome3.sushi.enable = mkDefault true;
+    services.gnome3.tracker.enable = mkDefault true;
+    hardware.pulseaudio.enable = mkDefault true;
+    services.telepathy.enable = mkDefault true;
+    networking.networkmanager.enable = mkDefault true;
+    services.upower.enable = config.powerManagement.enable;
+    hardware.bluetooth.enable = mkDefault true;
+
+    services.xserver.desktopManager.session = singleton {
+      name = "budgie";
+      bgSupport = true;
+      start = ''
+        # Set GTK_DATA_PREFIX so that GTK+ can find the themes
+        export GTK_DATA_PREFIX=${config.system.path}
+
+        # find theme engines
+        export GTK_PATH=${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0
+
+        # Let nautilus find extensions
+        export NAUTILUS_EXTENSION_DIR=${config.system.path}/lib/nautilus/extensions-3.0/
+
+        # Find the mouse
+        export XCURSOR_PATH=~/.icons:${config.system.path}/share/icons
+
+        # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
+        ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update
+
+        ${pkgs.budgie.budgie-desktop}/bin/budgie-desktop&
+        waitPID=$!
+      '';
+    };
+
+    environment.systemPackages = with gnome3; [
+      pkgs.budgie.budgie-desktop pkgs.arc-gtk-theme pkgs.moka-icon-theme
+      pkgs.desktop_file_utils pkgs.ibus pkgs.shared_mime_info glib gtk3
+      glib_networking gvfs dconf gnome-backgrounds gnome_control_center
+      gnome-menus gnome_settings_daemon gnome_themes_standard defaultIconTheme
+      pkgs.hicolor_icon_theme empathy eog epiphany evince nautilus totem
+      gnome-calculator gnome-screenshot gnome-system-monitor gnome_terminal
+      file-roller gedit ];
+
+    environment.pathsToLink = [ "/share" ];
+  };
+
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 998bcd354c53..127a15c0f808 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -19,7 +19,7 @@ in
   # E.g., if KDE is enabled, it supersedes xterm.
   imports = [
     ./none.nix ./xterm.nix ./xfce.nix ./kde4.nix ./kde5.nix
-    ./e19.nix ./gnome3.nix ./kodi.nix
+    ./e19.nix ./gnome3.nix ./budgie.nix ./kodi.nix
   ];
 
   options = {
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index c1e14e45d759..212fdff0947d 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -67,7 +67,7 @@ in {
       description = "Which GNOME 3 package set to use.";
       apply = p: if p == null then pkgs.gnome3 else p;
     };
-    
+
     environment.gnome3.excludePackages = mkOption {
       default = [];
       example = literalExample "[ pkgs.gnome3.totem ]";
diff --git a/pkgs/desktops/budgie/budgie-desktop.nix b/pkgs/desktops/budgie/budgie-desktop.nix
new file mode 100644
index 000000000000..de5c71720681
--- /dev/null
+++ b/pkgs/desktops/budgie/budgie-desktop.nix
@@ -0,0 +1,60 @@
+{ stdenv, fetchgit, makeWrapper, autoreconfHook, pkgconfig, libuuid, clutter_1_24,
+  glib, gobjectIntrospection, gnome3_18, libpulseaudio, libwnck, vala_0_28,
+  intltool, libxml2, gettext, librsvg, gdk_pixbuf, polkit }:
+
+let
+  gnome3 = gnome3_18;
+in
+stdenv.mkDerivation rec {
+  name = "budgie-desktop-${version}";
+  version = "10.2.2";
+
+  src = fetchgit {
+    url = https://github.com/solus-project/budgie-desktop.git;
+    rev = "refs/tags/v${version}";
+    sha256 = "0q1x8x9pw1zfw3qpiq5h8k15snpim67qisa5x7mx17bvxrxzrh46";
+    deepClone = true;
+  };
+
+  buildInputs = [ autoreconfHook makeWrapper pkgconfig clutter_1_24 libuuid glib
+                  gobjectIntrospection gnome3.gtk gnome3.defaultIconTheme
+                  gnome3.libpeas gnome3.mutter gnome3.gnome_desktop
+                  gnome3.gnome-menus gnome3.gnome_session librsvg gdk_pixbuf
+                  libpulseaudio libwnck vala_0_28 intltool libxml2
+                  gettext polkit ];
+
+  preConfigure = ''
+    substituteInPlace autogen.sh \
+      --replace '`which autoreconf`' '"x"' \
+      --replace 'DEF_OPTS="--prefix=/usr --sysconfdir=/etc"' 'DEF_OPTS="--prefix=$out --sysconfdir=$out/etc"'
+    substituteInPlace session/budgie-desktop.in \
+      --replace 'exec gnome-session' 'exec ${gnome3.gnome_session}/bin/gnome-session'
+  '';
+
+  # fatal error: gio/gdesktopappinfo.h: No such file or directory
+  NIX_CFLAGS_COMPILE = "-I${glib}/include/gio-unix-2.0";
+
+  configureScript = "./autogen.sh";
+
+  makeFlags = "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0 INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0";
+
+  preFixup = ''
+    wrapProgram "$out/bin/budgie-panel" \
+      --prefix GI_TYPELIB_PATH : "$out/lib/girepository-1.0:$GI_TYPELIB_PATH" \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+      --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:${gnome3.gnome_themes_standard}/share:$GSETTINGS_SCHEMAS_PATH"
+    wrapProgram "$out/bin/budgie-wm" \
+      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
+      --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH"
+    wrapProgram "$out/bin/budgie-desktop" \
+      --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://solus-project.com;
+    description = "Flagship desktop of the Solus Project";
+    license = [ licenses.gpl3 licenses.lgpl3 ];
+    maintainers = with maintainers; [ jgillich ];
+  };
+
+}
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
new file mode 100644
index 000000000000..a00d29404441
--- /dev/null
+++ b/pkgs/desktops/budgie/default.nix
@@ -0,0 +1,4 @@
+{ callPackage, pkgs }:
+rec {
+  budgie-desktop = callPackage ./budgie-desktop.nix { };
+}
diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
index e61a1327a82b..2828d2fe1dad 100644
--- a/pkgs/misc/themes/arc/default.nix
+++ b/pkgs/misc/themes/arc/default.nix
@@ -1,17 +1,20 @@
-{ stdenv, autoconf, automake, fetchFromGitHub, gnome3, gtk, gtk-engine-murrine, pkgconfig}:
+{ stdenv, autoconf, automake, fetchFromGitHub, gnome3, gtk-engine-murrine, pkgconfig}:
 
 stdenv.mkDerivation rec {
-  version = "2015-10-21";
+  version = "2015-12-14";
   name = "arc-gtk-theme-git-${version}";
+
   src = fetchFromGitHub {
     owner = "horst3180";
     repo = "arc-theme";
-    sha256 = "09s452ysg5ys5i3ahb2dgdmr9j64b92hy9rgfvbgw6r5kdrnb60s";
-    rev = "f4c71247cf9470037d052ae4a12b86073d0001ff";
+    rev = "946cbf56077088444d6248e3e9cea76dce237e6d";
+    sha256 = "0l4j4db07cill0xz7b7xh2nk8zjmh211z4j2k48a5iwd3g9a2p5b";
   };
 
   preferLocalBuild = true;
 
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
   buildInputs = [ autoconf automake gtk-engine-murrine pkgconfig ];
 
   configureScript = "./autogen.sh";
diff --git a/pkgs/misc/themes/moka-icon-theme/default.nix b/pkgs/misc/themes/moka-icon-theme/default.nix
new file mode 100644
index 000000000000..8409de1505ff
--- /dev/null
+++ b/pkgs/misc/themes/moka-icon-theme/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, autoreconfHook, fetchFromGitHub, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "moka-icon-theme-${version}";
+  version = "git-20151227";
+
+  src = fetchFromGitHub {
+    owner = "moka-project";
+    repo = "moka-icon-theme";
+    rev = "edba1587f4b3014210ca3857bb5fbf913e9a5fd5";
+    sha256 = "112k6phg62cbi669mmamb6y1avjb6qvdn49nszaq26mnwq9r80jk";
+  };
+
+  buildInputs = [ autoreconfHook pkgconfig ];
+
+  configureScript = "sh ./autogen.sh";
+
+  makeFlags = "DESTDIR=$(out)";
+
+  meta = {
+    description = "Moka Icon Theme";
+    license = stdenv.lib.licenses.cc-by-sa-40;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ jgillich ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32029acdd00f..9becd5d1b7cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14491,6 +14491,8 @@ let
 
   ### DESKTOP ENVIRONMENTS
 
+  budgie = callPackage ../desktops/budgie { };
+
   cinnamon = recurseIntoAttrs rec {
     callPackage = newScope pkgs.cinnamon;
     inherit (gnome3) gnome_common libgnomekbd gnome-menus zenity;
@@ -14769,6 +14771,8 @@ let
 
   mate-themes = callPackage ../misc/themes/mate-themes { };
 
+  moka-icon-theme = callPackage ../misc/themes/moka-icon-theme { };
+
   numix-gtk-theme = callPackage ../misc/themes/gtk3/numix-gtk-theme { };
 
   kde5PackagesFun = self: with self; {
