From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dwm-status: improve composability of service config
Date: Sat, 10 Aug 2019 16:00:21 +0000
Message-ID: <66445.patch.83de635b19d9@nixpkgs.nixlore.dev>
In-Reply-To: <66445@nixpkgs.nixlore.dev>
References: <66445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66445/commits/83de635b19d981c5fc63248b263aa6b28d5a384a
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break existing configurations but as this module is still only
available through nixos-unstable, the change is still possible.
---
 nixos/modules/services/misc/dwm-status.nix | 39 ++++++++++++----------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
index b98a42e6a6d2..c07858c2ff7e 100644
--- a/nixos/modules/services/misc/dwm-status.nix
+++ b/nixos/modules/services/misc/dwm-status.nix
@@ -5,13 +5,11 @@ with lib;
 let
   cfg = config.services.dwm-status;
 
-  order = concatMapStringsSep "," (feature: ''"${feature}"'') cfg.order;
+  features = [ "audio" "backlight" "battery" "cpu_load" "network" "time" ];
 
-  configFile = pkgs.writeText "dwm-status.toml" ''
-    order = [${order}]
+  configText = builtins.toJSON ({ inherit (cfg) order; } // cfg.extraConfig);
 
-    ${cfg.extraConfig}
-  '';
+  configFile = pkgs.writeText "dwm-status.json" configText;
 in
 
 {
@@ -29,24 +27,31 @@ in
         default = pkgs.dwm-status;
         defaultText = "pkgs.dwm-status";
         example = "pkgs.dwm-status.override { enableAlsaUtils = false; }";
-        description = ''
-          Which dwm-status package to use.
-        '';
+        description = "Which dwm-status package to use.";
       };
 
       order = mkOption {
-        type = types.listOf (types.enum [ "audio" "backlight" "battery" "cpu_load" "network" "time" ]);
-        description = ''
-          List of enabled features in order.
-        '';
+        type = types.listOf (types.enum features);
+        description = "List of enabled features in order.";
       };
 
       extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra config in TOML format.
+        type = types.attrs;
+        default = {};
+        example = literalExample ''
+          {
+            separator = "#";
+
+            battery = {
+              notifier_levels = [ 2 5 10 15 20 ];
+            };
+
+            time = {
+              format = "%H:%M";
+            };
+          }
         '';
+        description = "Extra config of dwm-status.";
       };
 
     };
@@ -61,7 +66,7 @@ in
     services.upower.enable = elem "battery" cfg.order;
 
     systemd.user.services.dwm-status = {
-      description = "Highly performant and configurable DWM status service";
+      description = "DWM status service";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
 
