From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/pantheon: add an apps.enable option
Date: Sat, 21 Dec 2019 00:17:44 +0000
Message-ID: <76116.patch.4fb91d10c8e9@nixpkgs.nixlore.dev>
In-Reply-To: <76116@nixpkgs.nixlore.dev>
References: <76116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76116/commits/4fb91d10c8e9427f4df178e3aba205d1d353687e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/pantheon.nix         | 26 +++++++++++++++++--
 pkgs/desktops/pantheon/default.nix            |  8 +-----
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 53c0458f1943..6fdcbed70b82 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -26,6 +26,8 @@ in
          enable = mkEnableOption "contractor, a desktop-wide extension service used by Pantheon";
       };
 
+      apps.enable = mkEnableOption "Pantheon default applications";
+
     };
 
     services.xserver.desktopManager.pantheon = {
@@ -121,6 +123,7 @@ in
         switchboard-plug-power
         elementary-default-settings
       ];
+      services.pantheon.apps.enable = mkDefault true;
       services.pantheon.contractor.enable = mkDefault true;
       services.gnome3.at-spi2-core.enable = true;
       services.gnome3.evolution-data-server.enable = true;
@@ -186,7 +189,7 @@ in
           gnome3.geary
           gnome3.epiphany
           gnome3.gnome-font-viewer
-        ] ++ pantheon.apps) config.environment.pantheon.excludePackages)
+        ]) config.environment.pantheon.excludePackages)
         ++ (with pkgs;
         [
           adwaita-qt
@@ -209,7 +212,6 @@ in
       fonts.fonts = with pkgs; [
         open-sans
         roboto-mono
-        pantheon.elementary-redacted-script # needed by screenshot-tool
       ];
 
       fonts.fontconfig.defaultFonts = {
@@ -218,6 +220,26 @@ in
       };
     })
 
+    (mkIf serviceCfg.apps.enable {
+      environment.systemPackages = (with pkgs.pantheon; pkgs.gnome3.removePackagesByName [
+        elementary-calculator
+        elementary-calendar
+        elementary-camera
+        elementary-code
+        elementary-files
+        elementary-music
+        elementary-photos
+        elementary-screenshot-tool
+        elementary-terminal
+        elementary-videos
+      ] config.environment.pantheon.excludePackages);
+
+      # needed by screenshot-tool
+      fonts.fonts = [
+        pkgs.pantheon.elementary-redacted-script
+      ];
+    })
+
     (mkIf serviceCfg.contractor.enable {
       environment.systemPackages = with  pkgs.pantheon; [
         contractor
diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 9e5391243bd1..c91844391bec 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -3,13 +3,6 @@
 
 lib.makeScope pkgs.newScope (self: with self; {
 
-  apps = [
-    elementary-calculator elementary-calendar
-    elementary-camera elementary-code elementary-files
-    elementary-music elementary-photos elementary-screenshot-tool
-    elementary-terminal elementary-videos switchboard-with-plugs
-  ];
-
   artwork = [
     elementary-gtk-theme
     elementary-icon-theme
@@ -22,6 +15,7 @@ lib.makeScope pkgs.newScope (self: with self; {
     elementary-session-settings
     elementary-shortcut-overlay
     gala
+    switchboard-with-plugs
     wingpanel-with-indicators
   ];
 
