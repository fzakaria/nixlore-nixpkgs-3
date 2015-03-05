From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests: add hibernation test
Date: Thu, 05 Mar 2015 14:55:06 +0000
Message-ID: <6679.patch.b98d16a839e0@nixpkgs.nixlore.dev>
In-Reply-To: <6679@nixpkgs.nixlore.dev>
References: <6679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6679/commits/b98d16a839e0bcebc50f84608f2ab29994df39f4
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix         |  1 +
 nixos/tests/hibernate.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/hibernate.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index cc451f7fe15b..da2c069fcf4a 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -254,6 +254,7 @@ in rec {
   tests.fleet = scrubDrv (import tests/fleet.nix { system = "x86_64-linux"; });
   #tests.gitlab = callTest tests/gitlab.nix {};
   tests.gnome3 = callTest tests/gnome3.nix {};
+  tests.hibernate = callTest tests/hibernate.nix {};
   tests.i3wm = callTest tests/i3wm.nix {};
   tests.installer.grub1 = forAllSystems (system: scrubDrv (import tests/installer.nix { inherit system; }).grub1.test);
   tests.installer.lvm = forAllSystems (system: scrubDrv (import tests/installer.nix { inherit system; }).lvm.test);
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
new file mode 100644
index 000000000000..2d6da64e4ced
--- /dev/null
+++ b/nixos/tests/hibernate.nix
@@ -0,0 +1,27 @@
+# Test whether hibernation from partition works.
+
+import ./make-test.nix (pkgs: {
+  name = "hibernate";
+
+  machine = { config, lib, pkgs, ... }: with lib; {
+    virtualisation = {
+      emptyDiskImages = [ config.virtualisation.memorySize ];
+      vlans = [ ];
+    };
+    swapDevices = mkOverride 0 [ { device = "/dev/vdb"; } ];
+    boot.tmpOnTmpfs = true;
+  };
+
+  testScript =
+    ''
+      $machine->waitForUnit("multi-user.target");
+      $machine->succeed("mkswap /dev/vdb");
+      $machine->succeed("swapon -a");
+      $machine->succeed("touch /tmp/test");
+      $machine->execute("systemctl hibernate &");
+      $machine->waitForShutdown;
+      $machine->start;
+      $machine->succeed("test -f /tmp/test");
+    '';
+
+})
