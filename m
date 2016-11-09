From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] display manager: use extensible option types
Date: Wed, 09 Nov 2016 02:54:43 +0000
Message-ID: <20271.patch.d445fcbd9914@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/d445fcbd991431f51a1e37344a13aa63cf4f8b29
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/auto.nix    | 25 ++++++-------------
 .../services/x11/display-managers/default.nix | 19 ++++++++++++++
 .../services/x11/display-managers/gdm.nix     | 15 ++++-------
 .../display-managers/lightdm-greeters/gtk.nix |  2 +-
 .../services/x11/display-managers/lightdm.nix | 16 ++++--------
 .../services/x11/display-managers/sddm.nix    | 16 ++++--------
 .../services/x11/display-managers/slim.nix    | 16 ++++++++----
 nixos/modules/services/x11/xserver.nix        |  2 ++
 8 files changed, 55 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/auto.nix b/nixos/modules/services/x11/display-managers/auto.nix
index c02ccdf12b65..17e1d960bfa8 100644
--- a/nixos/modules/services/x11/display-managers/auto.nix
+++ b/nixos/modules/services/x11/display-managers/auto.nix
@@ -15,17 +15,11 @@ in
 
   options = {
 
-    services.xserver.displayManager.auto = {
+    services.xserver.displayManager.select = mkOption {
+      type = with types; nullOr (enum [ "auto" ]);
+    };
 
-      enable = mkOption {
-        default = false;
-        description = ''
-          Whether to enable the fake "auto" display manager, which
-          automatically logs in the user specified in the
-          <option>user</option> option.  This is mostly useful for
-          automated tests.
-        '';
-      };
+    services.xserver.displayManager.auto = {
 
       user = mkOption {
         default = "root";
@@ -36,17 +30,12 @@ in
 
   };
 
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-
+  config = mkIf (dmcfg.select == "auto") {
     services.xserver.displayManager.slim = {
-      enable = true;
-      autoLogin = true;
+      enabled     = true;
+      autoLogin   = true;
       defaultUser = cfg.user;
     };
-
   };
 
 }
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 58773685ec1f..a247f66554df 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -205,6 +205,14 @@ in
 
     services.xserver.displayManager = {
 
+      select = mkOption {
+        type = with types; nullOr (enum [ ]);
+        default = null;
+        description = ''
+          Select which display manager to use.
+        '';
+      };
+
       xauthBin = mkOption {
         internal = true;
         default = "${xorg.xauth}/bin/xauth";
@@ -343,6 +351,17 @@ in
   imports = [
    (mkRemovedOptionModule [ "services" "xserver" "displayManager" "desktopManagerHandlesLidAndPower" ]
      "The option is no longer necessary because all display managers have already delegated lid management to systemd.")
+
+   # backward compatibility for pre extensible option types
+   (mkMergedOptionModule
+     (map
+       (dm: [ "services" "xserver" "displayManager" dm "enable" ])
+       [ "auto" "gdm" "kdm" "lightdm" "sddm" "slim" ])
+     [ "services" "xserver" "displayManager" "select" ]
+     (config:
+       findFirst (dm:
+         (getAttrFromPath [ "services" "xserver" "displayManager" dm "enable" ] config) == true
+       ) null [ "auto" "gdm" "kdm" "lightdm" "sddm" "slim" ]))
   ];
 
 }
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 6c63fede857f..987e328f2a61 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -16,14 +16,11 @@ in
 
   options = {
 
-    services.xserver.displayManager.gdm = {
+    services.xserver.displayManager.select = mkOption {
+      type = with types; nullOr (enum [ "gdm" ]);
+    };
 
-      enable = mkEnableOption ''
-        GDM as the display manager.
-        <emphasis>GDM in NixOS is not well-tested with desktops other
-        than GNOME, so use with caution, as it could render the
-        system unusable.</emphasis>
-      '';
+    services.xserver.displayManager.gdm = {
 
       debug = mkEnableOption ''
         debugging messages in GDM
@@ -72,7 +69,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.gdm.enable {
+  config = mkIf (cfg.select == "gdm") {
 
     assertions = [
       { assertion = cfg.gdm.autoLogin.enable -> cfg.gdm.autoLogin.user != null;
@@ -80,8 +77,6 @@ in
       }
     ];
 
-    services.xserver.displayManager.slim.enable = false;
-
     users.extraUsers.gdm =
       { name = "gdm";
         uid = config.ids.uids.gdm;
diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 1d5dcb2c7cbe..0310c7113667 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -117,7 +117,7 @@ in
 
   };
 
-  config = mkIf (ldmcfg.enable && cfg.enable) {
+  config = mkIf ((dmcfg.select == "lightdm") && cfg.enable) {
 
     services.xserver.displayManager.lightdm.greeter = mkDefault {
       package = wrappedGtkGreeter;
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 256bfb9ce3f4..f02bc229aa50 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -73,15 +73,11 @@ in
 
   options = {
 
-    services.xserver.displayManager.lightdm = {
+    services.xserver.displayManager.select = mkOption {
+      type = with types; nullOr (enum [ "lightdm" ]);
+    };
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable lightdm as the display manager.
-        '';
-      };
+    services.xserver.displayManager.lightdm = {
 
       greeter =  {
         enable = mkOption {
@@ -164,7 +160,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (dmcfg.select == "lightdm") {
 
     assertions = [
       { assertion = cfg.autoLogin.enable -> cfg.autoLogin.user != null;
@@ -187,8 +183,6 @@ in
       }
     ];
 
-    services.xserver.displayManager.slim.enable = false;
-
     services.xserver.displayManager.job = {
       logsXsession = true;
 
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 2eb7ddcb1ec0..1f0ce4ee8b60 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -75,15 +75,11 @@ in
 {
   options = {
 
-    services.xserver.displayManager.sddm = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable sddm as the display manager.
-        '';
-      };
+    services.xserver.displayManager.select = mkOption {
+      type = with types; nullOr (enum [ "sddm" ]);
+    };
 
+    services.xserver.displayManager.sddm = {
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -183,7 +179,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (dmcfg.select == "sddm") {
 
     assertions = [
       { assertion = cfg.autoLogin.enable -> cfg.autoLogin.user != null;
@@ -200,8 +196,6 @@ in
       }
     ];
 
-    services.xserver.displayManager.slim.enable = false;
-
     services.xserver.displayManager.job = {
       logsXsession = true;
 
diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
index 0c4dd1973b53..712c460620cf 100644
--- a/nixos/modules/services/x11/display-managers/slim.nix
+++ b/nixos/modules/services/x11/display-managers/slim.nix
@@ -45,13 +45,19 @@ in
 
   options = {
 
+    services.xserver.displayManager.select = mkOption {
+      type = with types; nullOr (enum [ "slim" ]);
+      example = "slim";
+    };
+
     services.xserver.displayManager.slim = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = config.services.xserver.enable;
+      enabled = mkOption {
+        type     = types.bool;
+        internal = true;
+        default  = dmcfg.select == "slim";
         description = ''
-          Whether to enable SLiM as the display manager.
+          Option to abstract slim usage.
         '';
       };
 
@@ -126,7 +132,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf dmcfg.slim.enabled {
 
     services.xserver.displayManager.job =
       { environment =
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 09fcdd0b72ba..4b781fc31d5a 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -516,6 +516,8 @@ in
 
   config = mkIf cfg.enable {
 
+    services.xserver.displayManager.select = mkDefault "slim";
+
     hardware.opengl.enable = mkDefault true;
 
     services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
