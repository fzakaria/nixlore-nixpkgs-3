From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/snapper: create missing .snapshots subvolumes on Btrfs
Date: Fri, 27 Dec 2024 00:34:48 +0000
Message-ID: <368449.patch.5034e3c0f693@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449/commits/5034e3c0f6939c4ad23a76db8fee6d96c6e793ef
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20241227003448.RtSfP1KzrXCXLPoB4eNBZR3xrPP1oOZlv_ul5jV5eNc@z>

Assisted-by: Codex (gpt-6.3-astra)
---
 nixos/modules/services/misc/snapper.nix | 38 +++++++++++++-
 nixos/tests/snapper.nix                 | 66 +++++++++++++++++--------
 2 files changed, 82 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index ed4d2ca317bc..e1e4c2864013 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -2,6 +2,7 @@
   config,
   pkgs,
   lib,
+  utils,
   ...
 }:
 let
@@ -48,8 +49,9 @@ let
       type = lib.types.path;
       description = ''
         Path of the subvolume or mount point.
-        This path is a subvolume and has to contain a subvolume named
-        .snapshots.
+        For Btrfs, NixOS creates the `.snapshots` subvolume if it is
+        missing. Existing subvolumes retain their permissions and ACLs.
+        An ordinary directory named `.snapshots` cannot be used.
         See also man:snapper(8) section PERMISSIONS.
       '';
     };
@@ -249,6 +251,9 @@ in
         "man:snapper(8)"
         "man:snapper-configs(5)"
       ];
+      setupUnits = lib.mapAttrsToList (
+        _: sub: "snapper-setup@${utils.escapeSystemdPath (toString sub.SUBVOLUME)}.service"
+      ) (lib.filterAttrs (_: sub: sub.FSTYPE == "btrfs") cfg.configs);
     in
     {
       environment = {
@@ -276,9 +281,38 @@ in
 
       services.dbus.packages = [ pkgs.snapper ];
 
+      systemd.targets.multi-user.wants = setupUnits;
+
+      # tmpfiles would create a regular directory even on Btrfs if / is on tmpfs or ext4.
+      systemd.services."snapper-setup@" = lib.mkIf (setupUnits != [ ]) {
+        description = "Prepare the Snapper snapshot subvolume for %f";
+        before = [ "snapperd.service" ];
+        unitConfig.RequiresMountsFor = "%f/.snapshots";
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          WorkingDirectory = "%f";
+          UMask = "0027";
+        };
+        path = [ pkgs.btrfs-progs ];
+        script = ''
+          btrfs subvolume show . >/dev/null
+          if [[ -L .snapshots ]]; then
+            echo "Refusing to follow symlink $PWD/.snapshots" >&2
+            exit 1
+          elif [[ -e .snapshots ]]; then
+            btrfs subvolume show .snapshots >/dev/null
+          else
+            btrfs subvolume create .snapshots
+          fi
+        '';
+      };
+
       systemd.services.snapperd = {
         description = "DBus interface for snapper";
         inherit documentation;
+        # With Requires=, one failed mount would block snapperd for all configurations.
+        wants = setupUnits;
         serviceConfig = {
           Type = "dbus";
           BusName = "org.opensuse.Snapper";
diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index b8a86c51d694..cd313831a816 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -3,7 +3,7 @@
   name = "snapper";
 
   nodes.machine =
-    { pkgs, lib, ... }:
+    { pkgs, ... }:
     {
       virtualisation.emptyDiskImages = [
         {
@@ -21,25 +21,51 @@
       };
       services.snapper.configs.home.SUBVOLUME = "/home";
       services.snapper.filters = "/nix";
+      environment.systemPackages = [ pkgs.acl ];
     };
 
-  testScript =
-    { nodes, ... }:
-    let
-      inherit (nodes.machine.services.snapper) snapshotRootOnBoot;
-    in
-    ''
-      machine.succeed("btrfs subvolume create /home/.snapshots")
-      machine.succeed("snapper -c home list")
-      machine.succeed("snapper -c home create --description empty")
-      machine.succeed("echo test > /home/file")
-      machine.succeed("snapper -c home create --description file")
-      machine.succeed("snapper -c home status 1..2")
-      machine.succeed("snapper -c home undochange 1..2")
-      machine.fail("ls /home/file")
-      machine.succeed("snapper -c home delete 2")
-      machine.succeed("systemctl --wait start snapper-timeline.service")
-      machine.succeed("systemctl --wait start snapper-cleanup.service")
-      machine.${if snapshotRootOnBoot then "succeed" else "fail"}("systemctl cat snapper-boot.service")
-    '';
+  nodes.btrfsroot = {
+    virtualisation.useDefaultFilesystems = false;
+    virtualisation.rootDevice = "/dev/vda";
+    virtualisation.fileSystems."/" = {
+      device = "/dev/vda";
+      fsType = "btrfs";
+      autoFormat = true;
+    };
+    services.snapper.configs.root.SUBVOLUME = "/";
+    services.snapper.snapshotRootOnBoot = true;
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("Btrfs home on a non-Btrfs root"):
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed("btrfs subvolume show /home/.snapshots")
+        assert machine.succeed("stat -c %u:%g:%a /home/.snapshots").strip() == "0:0:750"
+        machine.fail("systemctl cat snapper-boot.service")
+        machine.succeed("snapper -c home list")
+        machine.succeed("snapper -c home create --description empty")
+        machine.succeed("echo test > /home/file")
+        machine.succeed("snapper -c home create --description file")
+        machine.succeed("snapper -c home status 1..2")
+        machine.succeed("snapper -c home undochange 1..2")
+        machine.fail("ls /home/file")
+        machine.succeed("snapper -c home delete 2")
+        machine.succeed("systemctl --wait start snapper-timeline.service")
+        machine.succeed("systemctl --wait start snapper-cleanup.service")
+
+    with subtest("Preserve existing permissions and ACLs"):
+        machine.succeed("chgrp users /home/.snapshots")
+        machine.succeed("setfacl -m u:nobody:rx,o::x /home/.snapshots")
+        acl = machine.succeed("getfacl -p /home/.snapshots")
+        machine.succeed("systemctl stop snapperd.service snapper-setup@home.service")
+        machine.succeed("snapper -c home list")
+        machine.succeed("systemctl is-active snapper-setup@home.service")
+        assert machine.succeed("getfacl -p /home/.snapshots") == acl
+
+    with subtest("Snapshot a Btrfs root on first boot"):
+        btrfsroot.wait_for_unit("multi-user.target")
+        btrfsroot.succeed("btrfs subvolume show /.snapshots/1/snapshot")
+  '';
 }
