From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: add a themePackages module option so themes are not installed globally
Date: Sat, 05 Oct 2019 21:27:58 +0000
Message-ID: <70494.patch.939e85e5b4a1@nixpkgs.nixlore.dev>
In-Reply-To: <70494@nixpkgs.nixlore.dev>
References: <70494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70494/commits/939e85e5b4a120b5b2ce852bedca24a125168626
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/plasma5.nix   |  1 +
 .../services/x11/display-managers/sddm.nix      | 17 ++++++++++++++++-
 nixos/tests/plasma5.nix                         |  2 +-
 3 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index b10755df4dc2..57e384f488b0 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -221,6 +221,7 @@ in
 
       services.xserver.displayManager.sddm = {
         theme = mkDefault "breeze";
+        themePackages = with pkgs; [ plasma-workspace ];
       };
 
       security.pam.services.kde = { allowNullPassword = true; };
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 8847acb0c604..4eb8e3c2e22c 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -28,6 +28,11 @@ let
     ${cfg.stopScript}
   '';
 
+  themesEnv = pkgs.buildEnv {
+    name = "sddm-themes";
+    paths = [ sddm ] ++ cfg.themePackages;
+  };
+
   cfgFile = pkgs.writeText "sddm.conf" ''
     [General]
     HaltCommand=${pkgs.systemd}/bin/systemctl poweroff
@@ -38,7 +43,7 @@ let
 
     [Theme]
     Current=${cfg.theme}
-    ThemeDir=/run/current-system/sw/share/sddm/themes
+    ThemeDir=${themesEnv}/share/sddm/themes
     FacesDir=/run/current-system/sw/share/sddm/faces
 
     [Users]
@@ -122,6 +127,16 @@ in
         '';
       };
 
+      themePackages = mkOption {
+        default = [];
+        type = types.listOf types.package;
+        description = ''
+          Extra theme packages for sddm.
+          Add your themes here and then set the `theme` option
+          to the name of the theme you want to display.
+        '';
+      };
+
       autoNumlock = mkOption {
         type = types.bool;
         default = false;
diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index 88d4ff334369..41ad35482c18 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -32,7 +32,7 @@ import ./make-test.nix ({ pkgs, ...} :
     };
     hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     virtualisation.memorySize = 1024;
-    environment.systemPackages = [ sddm_theme ];
+    services.xserver.displayManager.sddm.themePackages = [ sddm_theme ];
   };
 
   testScript = { nodes, ... }: let
