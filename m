From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/deepin: add nixos desktop service
Date: Wed, 08 Jan 2020 01:05:17 +0000
Message-ID: <77293.patch.85f6d8ab9a9c@nixpkgs.nixlore.dev>
In-Reply-To: <77293@nixpkgs.nixlore.dev>
References: <77293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77293/commits/85f6d8ab9a9c154726203272f950ba4831aaaf0e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/deepin.nix  | 85 +++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |  2 +-
 2 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/deepin.nix

diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
new file mode 100644
index 000000000000..04663655fa8e
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/deepin.nix
@@ -0,0 +1,85 @@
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
+    services.xserver.displayManager.sessionPackages = [ pkgs.deepin.startdde ];
+    services.xserver.displayManager.defaultSession = mkForce "deepin";
+
+    hardware.bluetooth.enable = mkDefault true;
+    hardware.pulseaudio.enable = mkDefault true;
+    security.polkit.enable = true;
+    services.accounts-daemon.enable = true;
+    services.bamf.enable = true;
+    services.deepin.core.enable = true;
+    services.gnome3.at-spi2-core.enable = true;
+    services.gnome3.glib-networking.enable = true;
+    services.gnome3.gnome-keyring.enable = true;
+    services.gvfs.enable = true;
+    services.udisks2.enable = true;
+    services.upower.enable = config.powerManagement.enable;
+    services.xserver.libinput.enable = mkDefault true;
+    services.xserver.updateDbusEnvironment = true;
+
+    networking.networkmanager.enable = true;
+
+    fonts.fonts = with pkgs; [ noto-fonts ];
+
+    environment.systemPackages = with pkgs; [
+      deepin.dde-calendar
+      deepin.dde-daemon
+      (deepin.dde-dock.override { plugins = [ deepin.dde-file-manager ]; })
+      deepin.dde-kwin
+      deepin.dde-file-manager
+      deepin.dde-launcher
+      deepin.dde-polkit-agent
+      deepin.dde-session-ui
+      deepin.deepin-desktop-base
+      deepin.deepin-gtk-theme
+      deepin.deepin-icon-theme
+      deepin.deepin-image-viewer
+      deepin.deepin-movie-reborn
+      deepin.deepin-screenshot
+      deepin.deepin-shortcut-viewer
+      deepin.deepin-sound-theme
+      deepin.deepin-terminal
+      deepin.deepin-wallpapers
+      deepin.dpa-ext-gnomekeyring
+      deepin.qt5dxcb-plugin
+      deepin.qt5integration
+      deepin.startdde
+    ];
+
+    environment.variables.DDE_POLKIT_PLUGINS_DIRS = [ "${config.system.path}/lib/polkit-1-dde/plugins" ];
+
+    environment.variables.NIX_GSETTINGS_OVERRIDES_DIR = [
+      "${pkgs.deepin.deepin-desktop-schemas}/share/gsettings-schemas/${pkgs.deepin.deepin-desktop-schemas.name}/glib-2.0/schemas"
+    ];
+
+    # Link some extra directories in /run/current-system/sw/share
+    environment.pathsToLink = [
+      "/lib/polkit-1-dde/plugins"
+      "/share"
+    ];
+  };
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 970fa620c6b6..93a3057f2b23 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -20,7 +20,7 @@ in
   imports = [
     ./none.nix ./xterm.nix ./xfce.nix ./plasma5.nix ./lumina.nix
     ./lxqt.nix ./enlightenment.nix ./gnome3.nix ./kodi.nix ./maxx.nix
-    ./mate.nix ./pantheon.nix ./surf-display.nix ./cde.nix
+    ./mate.nix ./pantheon.nix ./deepin.nix ./surf-display.nix ./cde.nix
   ];
 
   options = {
