From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] deepin: add nixos service
Date: Sun, 16 Dec 2018 19:10:14 +0000
Message-ID: <52403.patch.c6af579e4d7f@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403/commits/c6af579e4d7fcde0058987b3554bbd93a6d3fba6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/deepin.nix  | 121 ++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |   8 +-
 .../deepin/go-gir-generator/default__.nix     |  63 +++++++++
 3 files changed, 188 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/deepin.nix
 create mode 100644 pkgs/desktops/deepin/go-gir-generator/default__.nix

diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
new file mode 100644
index 000000000000..f05921cebc51
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/deepin.nix
@@ -0,0 +1,121 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  xcfg = config.services.xserver;
+  cfg = xcfg.desktopManager.deepin;
+
+in
+
+{
+  options = {
+
+    services.xserver.desktopManager.deepin.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable the Deepin Desktop Environment";
+    };
+
+  };
+
+
+  config = mkIf (xcfg.enable && cfg.enable) {
+
+    #services.xserver.displayManager.extraSessionFilePackages = [ pkgs.deepin.startdde ];
+
+    services.xserver.desktopManager.session = singleton {
+      name = "deepin";
+      start = ''
+        echo ================================
+        echo PATH="''${PATH//:/$'\n'}"
+        echo ================================
+
+        exec ${pkgs.deepin.startdde}/sbin/startdde
+      '';
+    };
+
+    programs.dconf.enable = true;
+
+    services.gnome3.gnome-keyring.enable = true;
+
+    #services.upower.enable = config.powerManagement.enable;
+
+    networking.networkmanager.enable = true;
+
+    fonts.fonts = with pkgs; [ noto-fonts ];
+
+    environment.systemPackages = with pkgs; [
+      #deepin.startdde
+      #deepin.dde-session-ui
+      #deepin.deepin-desktop-schemas
+
+      deepin.dbus-factory
+      deepin.dde-api
+      deepin.dde-calendar
+      deepin.dde-daemon
+      deepin.dde-dock
+      deepin.dde-file-manager
+      deepin.dde-network-utils
+      deepin.dde-polkit-agent
+      deepin.dde-qt-dbus-factory
+      deepin.dde-session-ui
+      deepin.deepin-anything
+      deepin.deepin-desktop-base
+      deepin.deepin-desktop-schemas
+      deepin.deepin-gettext-tools
+      deepin.deepin-gtk-theme
+      deepin.deepin-icon-theme
+      deepin.deepin-image-viewer
+      deepin.deepin-menu
+      deepin.deepin-metacity
+      deepin.deepin-movie-reborn
+      deepin.deepin-mutter
+      deepin.deepin-shortcut-viewer
+      deepin.deepin-sound-theme
+      deepin.deepin-terminal
+      deepin.deepin-turbo
+      deepin.deepin-wallpapers
+      deepin.deepin-wm
+      deepin.dpa-ext-gnomekeyring
+      deepin.dtkcore
+      deepin.dtkwm
+      deepin.dtkwidget
+      deepin.go-dbus-factory
+      deepin.go-dbus-generator
+      deepin.go-gir-generator
+      deepin.go-lib
+      deepin.qt5dxcb-plugin
+      deepin.qt5integration
+      deepin.startdde
+    ];
+
+    # environment.etc = singleton
+    #   { source = xcfg.xkbDir;
+    #     target = "X11/xkb";
+    #   };
+
+    # Link some extra directories in /run/current-system/software/share
+    environment.pathsToLink = [
+      #"/share/deepin"
+      # FIXME: modules should link subdirs of `/share` rather than relying on this
+      "/share"
+      #"/bin"
+    ];
+
+    users.groups.deepin-daemon = { };
+    users.users.deepin-daemon = {
+      description = "Deepin daemon user";
+      isSystemUser = true;
+      group = "deepin-daemon";
+    };
+
+    users.groups.deepin-sound-player = { };
+    users.users.deepin-sound-player = {
+      description = "Deepin sound player";
+      isSystemUser = true;
+      group = "deepin-sound-player";
+    };
+  };
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index cce35aa28ba8..bed8513fb968 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -18,10 +18,10 @@ in
   # determines the default: later modules (if enabled) are preferred.
   # E.g., if Plasma 5 is enabled, it supersedes xterm.
   imports = [
-    ./none.nix ./xterm.nix ./xfce.nix ./plasma5.nix ./lumina.nix
-    ./lxqt.nix ./enlightenment.nix ./gnome3.nix ./kodi.nix ./maxx.nix
-    ./mate.nix
-  ];
+    ./none.nix ./xterm.nix ./deepin.nix ./xfce.nix ./plasma5.nix
+    ./lumina.nix ./lxqt.nix ./enlightenment.nix ./gnome3.nix
+    ./kodi.nix ./maxx.nix ./mate.nix
+];
 
   options = {
 
diff --git a/pkgs/desktops/deepin/go-gir-generator/default__.nix b/pkgs/desktops/deepin/go-gir-generator/default__.nix
new file mode 100644
index 000000000000..d65471e4349b
--- /dev/null
+++ b/pkgs/desktops/deepin/go-gir-generator/default__.nix
@@ -0,0 +1,63 @@
+{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, gobjectIntrospection, libgudev }:
+
+buildGoPackage rec {
+  name = "${pname}-${version}";
+  pname = "go-gir-generator";
+  version = "1.0.4";
+
+  goPackagePath = "gir";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "0yi3lsgkxi8ghz2c7msf2df20jxkvzj8s47slvpzz4m57i82vgzl";
+  };
+
+  #outputs = [ "bin" "out" ];
+
+  nativeBuildInputs = [
+    pkgconfig
+  ];
+
+  buildInputs = [
+    gobjectIntrospection
+    libgudev
+  ];
+
+  #makeFlags = [
+  #  "PREFIX=$(out)"
+  #  "HOME=$(TMP)"
+  #];
+
+  buildPhase = ''
+    pwd
+    echo -------------------------------------
+    make -C go/src/gir
+    echo -------------------------------------
+  '';
+
+  installPhase = ''
+    echo -------------------------------------
+    make -C go/src/gir PREFIX=$out install
+    echo -------------------------------------
+    mkdir -p $bin
+    mv $out/bin $bin
+    echo -------------------------------------
+  '';
+
+  postFixup = ''
+    echo -------------------------------------
+    find $bin $out -ls
+    echo -------------------------------------
+  '';
+
+
+  meta = with stdenv.lib; {
+    description = "Generate static golang bindings for GObject";
+    homepage = https://github.com/linuxdeepin/go-gir-generator;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
