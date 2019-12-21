From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/pantheon: don't abstract default packages to pkgs
Date: Sat, 21 Dec 2019 00:17:45 +0000
Message-ID: <76116.patch.4ed65a891c68@nixpkgs.nixlore.dev>
In-Reply-To: <76116@nixpkgs.nixlore.dev>
References: <76116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76116/commits/4ed65a891c682a85eec5cc6d4f7f5004e52d0fdf
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also cleanup a bit, we enabled gnome-settings-daemon even when using elementary-settings-daemon.
I wanted the nixos module ascribe the defaults, not these lists in pkgs.
---
 .../x11/desktop-managers/pantheon.nix         | 120 +++++++++++-------
 pkgs/desktops/pantheon/default.nix            |  25 ----
 2 files changed, 71 insertions(+), 74 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 6fdcbed70b82..474e7a577337 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -111,6 +111,7 @@ in
         fi
       '';
 
+      # Default services
       hardware.bluetooth.enable = mkDefault true;
       hardware.pulseaudio.enable = mkDefault true;
       security.polkit.enable = true;
@@ -121,17 +122,14 @@ in
       services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
       services.dbus.packages = with pkgs.pantheon; [
         switchboard-plug-power
-        elementary-default-settings
+        elementary-default-settings # accountsservice extensions
       ];
       services.pantheon.apps.enable = mkDefault true;
       services.pantheon.contractor.enable = mkDefault true;
       services.gnome3.at-spi2-core.enable = true;
       services.gnome3.evolution-data-server.enable = true;
       services.gnome3.glib-networking.enable = true;
-      # TODO: gnome-keyring's xdg autostarts will still be in the environment (from elementary-session-settings) if disabled forcefully
       services.gnome3.gnome-keyring.enable = true;
-      services.gnome3.gnome-settings-daemon.enable = true;
-      services.udev.packages = [ pkgs.pantheon.elementary-settings-daemon ];
       services.gvfs.enable = true;
       services.gnome3.rygel.enable = mkDefault true;
       services.gsignond.enable = mkDefault true;
@@ -148,67 +146,91 @@ in
         isAllowed = true;
         isSystem = true;
       };
-
+      # Use gnome-settings-daemon fork
+      services.udev.packages = [
+        pkgs.pantheon.elementary-settings-daemon
+      ];
+      systemd.packages = [
+        pkgs.pantheon.elementary-settings-daemon
+      ];
       programs.dconf.enable = true;
-      programs.evince.enable = mkDefault true;
-      programs.file-roller.enable = mkDefault true;
-      # Otherwise you can't store NetworkManager Secrets with
-      # "Store the password only for this user"
-      programs.nm-applet.enable = true;
-
-      # Shell integration for VTE terminals
-      programs.bash.vteIntegration = mkDefault true;
-      programs.zsh.vteIntegration = mkDefault true;
-
-      # Harmonize Qt5 applications under Pantheon
-      qt5.enable = true;
-      qt5.platformTheme = "gnome";
-      qt5.style = "adwaita";
-
       networking.networkmanager.enable = mkDefault true;
 
-      # Override GSettings schemas
-      environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
+      # Global environment
+      environment.systemPackages = with pkgs; [
+        desktop-file-utils
+        glib
+        gnome-menus
+        gnome3.adwaita-icon-theme
+        gtk3.out
+        hicolor-icon-theme
+        lightlocker
+        onboard
+        plank
+        qgnomeplatform
+        shared-mime-info
+        sound-theme-freedesktop
+        xdg-user-dirs
+      ] ++ (with pkgs.pantheon; [
+        # Artwork
+        elementary-gtk-theme
+        elementary-icon-theme
+        elementary-sound-theme
+        elementary-wallpapers
+
+        # Desktop
+        elementary-default-settings
+        elementary-session-settings
+        elementary-shortcut-overlay
+        gala
+        switchboard-with-plugs
+        wingpanel-with-indicators
+
+        # Services
+        cerbere
+        elementary-capnet-assist
+        elementary-dpms-helper
+        elementary-settings-daemon
+        pantheon-agent-geoclue2
+        pantheon-agent-polkit
+      ]) ++ (gnome3.removePackagesByName [
+        gnome3.geary
+        gnome3.epiphany
+        gnome3.gnome-font-viewer
+      ] config.environment.pantheon.excludePackages);
 
-      environment.sessionVariables.GNOME_SESSION_DEBUG = mkIf cfg.debug "1";
+      programs.evince.enable = mkDefault true;
+      programs.file-roller.enable = mkDefault true;
 
       # Settings from elementary-default-settings
       environment.sessionVariables.GTK_CSD = "1";
       environment.sessionVariables.GTK3_MODULES = [ "pantheon-filechooser-module" ];
       environment.etc."gtk-3.0/settings.ini".source = "${pkgs.pantheon.elementary-default-settings}/etc/gtk-3.0/settings.ini";
 
+      # Override GSettings schemas
+      environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
+
+      environment.sessionVariables.GNOME_SESSION_DEBUG = mkIf cfg.debug "1";
+
       environment.pathsToLink = [
         # FIXME: modules should link subdirs of `/share` rather than relying on this
         "/share"
       ];
 
-      environment.systemPackages =
-        pkgs.pantheon.artwork ++ pkgs.pantheon.desktop ++ pkgs.pantheon.services ++ cfg.sessionPath
-        ++ (with pkgs; gnome3.removePackagesByName
-        ([
-          gnome3.geary
-          gnome3.epiphany
-          gnome3.gnome-font-viewer
-        ]) config.environment.pantheon.excludePackages)
-        ++ (with pkgs;
-        [
-          adwaita-qt
-          desktop-file-utils
-          glib
-          glib-networking
-          gnome-menus
-          gnome3.adwaita-icon-theme
-          gtk3.out
-          hicolor-icon-theme
-          lightlocker
-          onboard
-          plank
-          qgnomeplatform
-          shared-mime-info
-          sound-theme-freedesktop
-          xdg-user-dirs
-        ]);
+      # Otherwise you can't store NetworkManager Secrets with
+      # "Store the password only for this user"
+      programs.nm-applet.enable = true;
+
+      # Shell integration for VTE terminals
+      programs.bash.vteIntegration = mkDefault true;
+      programs.zsh.vteIntegration = mkDefault true;
+
+      # Harmonize Qt5 applications under Pantheon
+      qt5.enable = true;
+      qt5.platformTheme = "gnome";
+      qt5.style = "adwaita";
 
+      # Default Fonts
       fonts.fonts = with pkgs; [
         open-sans
         roboto-mono
diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index c91844391bec..f99d18b6f26f 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -3,31 +3,6 @@
 
 lib.makeScope pkgs.newScope (self: with self; {
 
-  artwork = [
-    elementary-gtk-theme
-    elementary-icon-theme
-    elementary-sound-theme
-    elementary-wallpapers
-  ];
-
-  desktop = [
-    elementary-default-settings
-    elementary-session-settings
-    elementary-shortcut-overlay
-    gala
-    switchboard-with-plugs
-    wingpanel-with-indicators
-  ];
-
-  services = [
-    cerbere
-    elementary-capnet-assist
-    elementary-settings-daemon
-    elementary-dpms-helper
-    pantheon-agent-geoclue2
-    pantheon-agent-polkit
-  ];
-
   switchboardPlugs = [
     switchboard-plug-a11y switchboard-plug-about
     switchboard-plug-applications switchboard-plug-bluetooth
