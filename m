From: "YUBIZ" <k.sein1016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: add LUKS devices of swap
Date: Tue, 29 Dec 2026 07:18:31 +0000
Message-ID: <608831.patch.6fc116358a94@nixpkgs.nixlore.dev>
In-Reply-To: <608831@nixpkgs.nixlore.dev>
References: <608831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608831/commits/6fc116358a94059c3b7d9a3d591ea73d8c105cd5
X-GitHub-Login: YUBIZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../installer/tools/nixos-generate-config.pl  | 46 +++++++++++--------
 nixos/tests/nixos-generate-config.nix         | 31 ++++++++++++-
 2 files changed, 58 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 2c97757b7903..f399a202e312 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -352,10 +352,31 @@ sub findStableDevPath {
 
 push @attrs, "services.xserver.videoDrivers = [ \"$videoDriver\" ];" if $videoDriver;
 
+# If the given device is an open LUKS device, return the
+# boot.initrd.luks.devices entry for it.
+sub luksDeviceEntry {
+    my ($device) = @_;
+
+    my $deviceName = basename(abs_path($device));
+    my $dmUuid = read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet');
+    return "" unless $dmUuid =~ /^CRYPT-LUKS/;
+
+    my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
+    return "" unless scalar @slaves == 1;
+
+    my $slave = "/dev/" . basename($slaves[0]);
+    return "" unless -e $slave;
+
+    my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
+    chomp $dmName;
+    return "  boot.initrd.luks.devices.\"$dmName\".device = \"${\(findStableDevPath $slave)}\";\n\n";
+}
+
 # Generate the swapDevices option from the currently activated swap
 # devices.
 my @swaps = read_file("/proc/swaps", err_mode => 'carp');
 my @swapDevices;
+my $swapLuksDevices = "";
 if (@swaps) {
     shift @swaps;
     foreach my $swap (@swaps) {
@@ -369,6 +390,7 @@ if (@swaps) {
             # ignore them here
             next if ($swapFilename =~ /^\/dev\/zram/);
             push @swapDevices, "{ device = \"$dev\"; }";
+            $swapLuksDevices .= luksDeviceEntry $swapFilename;
         } elsif ($swapType =~ "file") {
             # swap *files* are more likely specified in configuration.nix, so
             # ignore them here.
@@ -541,24 +563,12 @@ EOF
     # If this filesystem is on a LUKS device, then add a
     # boot.initrd.luks.devices entry.
     if (-e $device) {
-        my $deviceName = basename(abs_path($device));
-        my $dmUuid = read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet');
-        if ($dmUuid =~ /^CRYPT-LUKS/)
-        {
-            my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
-            if (scalar @slaves == 1) {
-                my $slave = "/dev/" . basename($slaves[0]);
-                if (-e $slave) {
-                    my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
-                    chomp $dmName;
-                    # Ensure to add an entry only once
-                    my $luksDevice = "  boot.initrd.luks.devices.\"$dmName\".device";
-                    if ($fileSystems !~ /^\Q$luksDevice\E/m) {
-                        $fileSystems .= "$luksDevice = \"${\(findStableDevPath $slave)}\";\n\n";
-                    }
-                }
-            }
+        my $luksDevice = luksDeviceEntry $device;
+        # Ensure to add an entry only once
+        if ($fileSystems !~ /^\Q$luksDevice\E/m) {
+            $fileSystems .= $luksDevice;
         }
+        my $deviceName = basename(abs_path($device));
         if (-e "/sys/class/block/$deviceName/md/uuid") {
             $useSwraid = 1;
         }
@@ -607,7 +617,7 @@ my $modulePackages = toNixList(uniq @modulePackages);
 
 my $fsAndSwap = "";
 if (!$noFilesystems) {
-    $fsAndSwap = "\n$fileSystems  ";
+    $fsAndSwap = "\n$fileSystems$swapLuksDevices  ";
     $fsAndSwap .= "swapDevices =" . multiLineList("    ", @swapDevices) . ";\n";
 }
 
diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index 425d1b0eca42..61f37d47426f 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "nixos-generate-config";
   meta.maintainers = with lib.maintainers; [ basvandijk ];
@@ -21,6 +21,12 @@
     ];
 
     nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
+    environment.systemPackages = [ pkgs.cryptsetup ];
+    virtualisation.emptyDiskImages = [
+      64
+      64
+    ];
   };
   testScript = ''
     start_all()
@@ -54,5 +60,28 @@
     machine.succeed("nixos-generate-config")
     machine.succeed("nix-instantiate --parse /etc/nixos/flake.nix /etc/nixos/configuration.nix /etc/nixos/hardware-configuration.nix")
     machine.succeed("diff -r /etc/nixos /etc/nixos-with-flake-arg")
+
+    with subtest("Swap on LUKS gets a boot.initrd.luks.devices entry"):
+        machine.succeed(
+            "echo -n supersecret | cryptsetup luksFormat -q --pbkdf pbkdf2 --pbkdf-force-iterations 1000 /dev/vdb -",
+            "echo -n supersecret | cryptsetup open --key-file - /dev/vdb cryptswap",
+            # Like swapDevices.*.randomEncryption, which has no LUKS header to open in the initrd
+            "cryptsetup open --type plain --key-file /dev/urandom /dev/vdc randomswap",
+            "mkswap /dev/mapper/cryptswap",
+            "mkswap /dev/mapper/randomswap",
+            "swapon /dev/mapper/cryptswap /dev/mapper/randomswap",
+            "udevadm settle",
+        )
+        uuid = machine.succeed("cryptsetup luksUUID /dev/vdb").strip()
+        config = machine.succeed("nixos-generate-config --show-hardware-config")
+        print(config)
+        assert '{ device = "/dev/mapper/cryptswap"; }' in config
+        assert '{ device = "/dev/mapper/randomswap"; }' in config
+        assert (
+            f'boot.initrd.luks.devices."cryptswap".device = "/dev/disk/by-uuid/{uuid}";'
+            in config
+        )
+        assert 'boot.initrd.luks.devices."randomswap"' not in config
+        machine.succeed("nixos-generate-config --show-hardware-config | nix-instantiate --parse -")
   '';
 }
