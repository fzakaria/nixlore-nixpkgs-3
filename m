From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/snapper2: run nixpkgs-fmt
Date: Sun, 19 Jan 2020 21:00:33 +0000
Message-ID: <78046.patch.988a843f492d@nixpkgs.nixlore.dev>
In-Reply-To: <78046@nixpkgs.nixlore.dev>
References: <78046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78046/commits/988a843f492d82c2bbb8060af5033a31d99e1b7b
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 170 +++++++++++++-----------
 1 file changed, 91 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 6f3aaa973a04..2858fbd2bd2c 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -42,7 +42,7 @@ in
     };
 
     configs = mkOption {
-      default = { };
+      default = {};
       example = literalExample {
         home = {
           subvolume = "/home";
@@ -56,97 +56,109 @@ in
         Subvolume configuration
       '';
 
-      type = types.attrsOf (types.submodule {
-        options = {
-          subvolume = mkOption {
-            type = types.path;
-            description = ''
-              Path of the subvolume or mount point.
-              This path is a subvolume and has to contain a subvolume named
-              .snapshots.
-              See also man:snapper(8) section PERMISSIONS.
-            '';
-          };
-
-          fstype = mkOption {
-            type = types.enum [ "btrfs" ];
-            default = "btrfs";
-            description = ''
-              Filesystem type. Only btrfs is stable and tested.
-            '';
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            subvolume = mkOption {
+              type = types.path;
+              description = ''
+                Path of the subvolume or mount point.
+                This path is a subvolume and has to contain a subvolume named
+                .snapshots.
+                See also man:snapper(8) section PERMISSIONS.
+              '';
+            };
+
+            fstype = mkOption {
+              type = types.enum [ "btrfs" ];
+              default = "btrfs";
+              description = ''
+                Filesystem type. Only btrfs is stable and tested.
+              '';
+            };
+
+            extraConfig = mkOption {
+              type = types.lines;
+              default = "";
+              description = ''
+                Additional configuration next to SUBVOLUME and FSTYPE.
+                See man:snapper-configs(5).
+              '';
+            };
           };
-
-          extraConfig = mkOption {
-            type = types.lines;
-            default = "";
-            description = ''
-              Additional configuration next to SUBVOLUME and FSTYPE.
-              See man:snapper-configs(5).
-            '';
-          };
-        };
-      });
+        }
+      );
     };
   };
 
-  config = mkIf (cfg.configs != {}) (let
-    documentation = [ "man:snapper(8)" "man:snapper-configs(5)" ];
-  in {
+  config = mkIf (cfg.configs != {}) (
+    let
+      documentation = [ "man:snapper(8)" "man:snapper-configs(5)" ];
+    in
+      {
 
-    environment = {
+        environment = {
 
-      systemPackages = [ pkgs.snapper ];
+          systemPackages = [ pkgs.snapper ];
 
-      # Note: snapper/config-templates/default is only needed for create-config
-      #       which is not the NixOS way to configure.
-      etc = {
+          # Note: snapper/config-templates/default is only needed for create-config
+          #       which is not the NixOS way to configure.
+          etc = {
 
-        "sysconfig/snapper".text = ''
-          SNAPPER_CONFIGS="${lib.concatStringsSep " " (builtins.attrNames cfg.configs)}"
-        '';
+            "sysconfig/snapper".text = ''
+              SNAPPER_CONFIGS="${lib.concatStringsSep " " (builtins.attrNames cfg.configs)}"
+            '';
 
-      }
-      // (mapAttrs' (name: subvolume: nameValuePair "snapper/configs/${name}" ({
-        text = ''
-          ${subvolume.extraConfig}
-          FSTYPE="${subvolume.fstype}"
-          SUBVOLUME="${subvolume.subvolume}"
-        '';
-      })) cfg.configs)
-      // (lib.optionalAttrs (cfg.filters != null) {
-        "snapper/filters/default.txt".text = cfg.filters;
-      });
+          }
+          // (
+            mapAttrs' (
+              name: subvolume: nameValuePair "snapper/configs/${name}" (
+                {
+                  text = ''
+                    ${subvolume.extraConfig}
+                    FSTYPE="${subvolume.fstype}"
+                    SUBVOLUME="${subvolume.subvolume}"
+                  '';
+                }
+              )
+            ) cfg.configs
+          )
+          // (
+            lib.optionalAttrs (cfg.filters != null) {
+              "snapper/filters/default.txt".text = cfg.filters;
+            }
+          );
 
-    };
+        };
 
-    services.dbus.packages = [ pkgs.snapper ];
+        services.dbus.packages = [ pkgs.snapper ];
 
-    systemd.services.snapper-timeline = {
-      description = "Timeline of Snapper Snapshots";
-      inherit documentation;
-      serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
-    };
+        systemd.services.snapper-timeline = {
+          description = "Timeline of Snapper Snapshots";
+          inherit documentation;
+          serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
+        };
 
-    systemd.timers.snapper-timeline = {
-      description = "Timeline of Snapper Snapshots";
-      inherit documentation;
-      wantedBy = [ "basic.target" ];
-      timerConfig.OnCalendar = cfg.snapshotInterval;
-    };
+        systemd.timers.snapper-timeline = {
+          description = "Timeline of Snapper Snapshots";
+          inherit documentation;
+          wantedBy = [ "basic.target" ];
+          timerConfig.OnCalendar = cfg.snapshotInterval;
+        };
 
-    systemd.services.snapper-cleanup = {
-      description = "Cleanup of Snapper Snapshots";
-      inherit documentation;
-      serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --cleanup";
-    };
+        systemd.services.snapper-cleanup = {
+          description = "Cleanup of Snapper Snapshots";
+          inherit documentation;
+          serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --cleanup";
+        };
 
-    systemd.timers.snapper-cleanup = {
-      description = "Cleanup of Snapper Snapshots";
-      inherit documentation;
-      wantedBy = [ "basic.target" ];
-      timerConfig.OnBootSec = "10m";
-      timerConfig.OnUnitActiveSec = cfg.cleanupInterval;
-    };
-  });
+        systemd.timers.snapper-cleanup = {
+          description = "Cleanup of Snapper Snapshots";
+          inherit documentation;
+          wantedBy = [ "basic.target" ];
+          timerConfig.OnBootSec = "10m";
+          timerConfig.OnUnitActiveSec = cfg.cleanupInterval;
+        };
+      }
+  );
 }
-
