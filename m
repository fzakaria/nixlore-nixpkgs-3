From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/snapper: create .snapshots subvolume with required permissions
Date: Sun, 19 Jan 2020 21:00:34 +0000
Message-ID: <78046.patch.7b9ef70c7f59@nixpkgs.nixlore.dev>
In-Reply-To: <78046@nixpkgs.nixlore.dev>
References: <78046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78046/commits/7b9ef70c7f59d8dc3b21854ef9a7baa2762bd90b
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also update test.
---
 nixos/modules/services/misc/snapper.nix | 46 ++++++++++++++++++++++---
 nixos/tests/snapper.nix                 | 40 +++++++++++++++------
 2 files changed, 72 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 2858fbd2bd2c..778763336453 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -63,9 +63,8 @@ in
               type = types.path;
               description = ''
                 Path of the subvolume or mount point.
-                This path is a subvolume and has to contain a subvolume named
-                .snapshots.
-                See also man:snapper(8) section PERMISSIONS.
+                A child subvolume with required permissions will be created at .snapshots
+                if it does not exist yet.
               '';
             };
 
@@ -77,11 +76,32 @@ in
               '';
             };
 
+            allowUsers = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              description = ''
+                List of users allowed to operate the configuration. root is always
+                implicitely contained in this list.
+                These users must have permissions to traverse directories up
+                to the specified subvolume.
+              '';
+            };
+
+            allowGroups = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              description = ''
+                List of groups allowed to operate the configuration.
+                These groups must have permissions to traverse directories up
+                to the specified subvolume.
+              '';
+            };
+
             extraConfig = mkOption {
               type = types.lines;
               default = "";
               description = ''
-                Additional configuration next to SUBVOLUME and FSTYPE.
+                Additional configuration next to SUBVOLUME, ALLOW_USERS, ALLOW_GROUPS, and FSTYPE.
                 See man:snapper-configs(5).
               '';
             };
@@ -118,6 +138,8 @@ in
                     ${subvolume.extraConfig}
                     FSTYPE="${subvolume.fstype}"
                     SUBVOLUME="${subvolume.subvolume}"
+                    ALLOW_USERS=${lib.concatStringsSep " " subvolume.allowUsers}
+                    ALLOW_GROUPS=${lib.concatStringsSep " " subvolume.allowGroups}
                   '';
                 }
               )
@@ -131,6 +153,22 @@ in
 
         };
 
+        systemd.services.snapper-subvolume-setup = {
+          description = "Creates .snapshots subvolumes for Snapper Snapshots";
+          inherit documentation;
+          script = let
+            config = cfg: "v /.snapshots 0770 root root\n" + (
+              let
+                acl = lib.concatMapStringsSep "," (x: "${x}:r-x") ((map (u: "u:${u}") cfg.allowUsers) ++ (map (g: "g:${g}") cfg.allowGroups));
+              in
+                optionalString (acl != "") "a /.snapshots - - - - ${acl}"
+            );
+            cmd = cfg: "systemd-tmpfiles --create --root ${cfg.subvolume} ${builtins.toFile "snapper-subvolume-setup.conf" (config cfg)}";
+          in
+          lib.concatStringsSep "\n" (lib.mapAttrsToList (name: cfg: cmd cfg) cfg.configs);
+          wantedBy = [ "multi-user.target" ];
+        };
+
         services.dbus.packages = [ pkgs.snapper ];
 
         systemd.services.snapper-timeline = {
diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index 018102d7f640..dac70e805ab6 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -15,20 +15,40 @@ import ./make-test-python.nix ({ ... }:
         fsType = "btrfs";
       };
     };
-    services.snapper.configs.home.subvolume = "/home";
+
+    users.users = {
+      alice = { isNormalUser = true; };
+      bob = { group = "foo"; };
+      charlie = {};
+    };
+    users.groups.foo = {};
+    services.snapper.configs.home = {
+      subvolume = "/home";
+      allowUsers = [ "alice" ];
+      allowGroups = [ "foo" ];
+    };
     services.snapper.filters = "/nix";
+    # users.users.createHome apparently happens before /home is mounted.
+    systemd.tmpfiles.rules = [
+      "d /home/alice 700 alice users"
+    ];
   };
 
   testScript = ''
-    machine.succeed("btrfs subvolume create /home/.snapshots")
-    machine.succeed("snapper -c home list")
-    machine.succeed("snapper -c home create --description empty")
-    machine.succeed("echo test > /home/file")
-    machine.succeed("snapper -c home create --description file")
-    machine.succeed("snapper -c home status 1..2")
-    machine.succeed("snapper -c home undochange 1..2")
-    machine.fail("ls /home/file")
-    machine.succeed("snapper -c home delete 2")
+    def doas(user, cmd):
+        return machine.succeed(f"sudo -u {user} sh -c '{cmd}'")
+
+
+    machine.wait_for_unit("multi-user.target")
+    doas("alice", "snapper -c home list")
+    doas("alice", "snapper -c home create --description empty")
+    doas("alice", "echo test > /home/alice/file")
+    doas("bob", "snapper -c home create --description file")
+    machine.fail("sudo -u charlie snapper -c home create --description denied")
+    print(doas("alice", "snapper -c home status 1..2"))
+    doas("alice", "snapper -c home undochange 1..2")
+    machine.fail("ls /home/alice/file")
+    doas("bob", "snapper -c home delete 2")
     machine.succeed("systemctl --wait start snapper-timeline.service")
     machine.succeed("systemctl --wait start snapper-cleanup.service")
   '';
