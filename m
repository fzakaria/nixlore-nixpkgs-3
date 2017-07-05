From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] NixOS Snapper extentions
Date: Wed, 05 Jul 2017 14:56:57 +0000
Message-ID: <27154.patch.7a318c47fccb@nixpkgs.nixlore.dev>
In-Reply-To: <27154@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154/commits/7a318c47fccb4008b42ceb703266005c2c80ff8f
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* added option to set global displays difference filter
* instead of mountPoints all paths are allowed
* added hint to user, that she/he is responsible for creating the
  subvolumes of given path and its child .snapshots
---
 nixos/modules/services/misc/snapper.nix | 58 ++++++++++++++++---------
 nixos/tests/snapper.nix                 |  3 +-
 2 files changed, 39 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index b9603ed7fd78..922b3b46b54d 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -33,11 +33,19 @@ in
       '';
     };
 
+    filters = mkOption {
+      type = types.nullOr types.lines;
+      default = null;
+      description = ''
+        Global display difference filter. See man:snapper(8) for more details.
+      '';
+    };
+
     configs = mkOption {
       default = { };
       example = literalExample {
         "home" = {
-          mountPoint = "/home";
+          snapshot = "/home";
           extraConfig = ''
             ALLOW_USERS="alice"
           '';
@@ -46,17 +54,30 @@ in
 
       type = types.attrsOf (types.submodule {
         options = {
-          mountPoint = mkOption {
-            type = types.string;
+          subvolume = mkOption {
+            type = types.path;
+            description = ''
+              Path of the subvolume or mount point.
+              This path is a subvolume and has to contain a subvolumed named
+              .snapshots.
+              See also man:snapper(8) section PERMISSIONS.
+            '';
+          };
+
+          fstype = mkOption {
+            type = types.enum [ "btrfs" ];
+            default = "btrfs";
+            description = ''
+              Filesystem type. Only btrfs is stable and tested.
+            '';
           };
 
           extraConfig = mkOption {
             type = types.lines;
             default = "";
             description = ''
-              see man:snapper(8)
-
-              Note: FSTYPE and SUBVOLUME are already set
+              Additional configuration next to SUBVOLUME and FSTYPE.
+              See man:snapper-configs(5).
             '';
           };
         };
@@ -72,33 +93,28 @@ in
 
       systemPackages = [ pkgs.snapper ];
 
-      # Note: snapper/config-templates/default is not needed
+      # Note: snapper/config-templates/default is only needed for create-config
+      #       which is not the NixOS way to configure.
       etc = {
 
         "sysconfig/snapper".text = ''
           SNAPPER_CONFIGS="${lib.concatStringsSep " " (builtins.attrNames cfg.configs)}"
         '';
 
-      } // mapAttrs' (name: subvolume: nameValuePair "snapper/configs/${name}" (
-      {
+      }
+      // (mapAttrs' (name: subvolume: nameValuePair "snapper/configs/${name}" ({
         text = ''
           ${subvolume.extraConfig}
-
-          # mandatory for rollback!
-          FSTYPE="${(builtins.getAttr subvolume.mountPoint config.fileSystems).fsType}"
-
-          SUBVOLUME="${subvolume.mountPoint}"
+          FSTYPE="${subvolume.fstype}"
+          SUBVOLUME="${subvolume.subvolume}"
         '';
-      })) cfg.configs;
+      })) cfg.configs)
+      // (lib.optionalAttrs (cfg.filters != null) {
+        "snapper/filters/default.txt".text = cfg.filters;
+      });
 
     };
 
-    # TODO: automatically create subvolume .snapshots for each config
-    #
-    # Only possible if filesystem is mounted
-    #   system.activationScripts is executed during boot before mounting
-    #   systemd.mounts.<mountPoint> could be a way to go
-
     services.dbus.packages = [ pkgs.snapper ];
 
     systemd.services.snapper-timeline = {
diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index 163eb1d1bc33..74ec22fd3499 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -15,7 +15,8 @@ import ./make-test.nix ({ ... }:
         fsType = "btrfs";
       };
     };
-    services.snapper.configs.home.mountPoint = "/home";
+    services.snapper.configs.home.subvolume = "/home";
+    services.snapper.filters = "/nix";
   };
 
   testScript = ''
