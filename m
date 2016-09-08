From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: encrypt swap partitions by default
Date: Thu, 08 Sep 2016 15:26:31 +0000
Message-ID: <18443.patch.1085cd035cab@nixpkgs.nixlore.dev>
In-Reply-To: <18443@nixpkgs.nixlore.dev>
References: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443/commits/1085cd035cab8e5ed26277fdaea6b45e0497845b
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nixos-generate-config.pl  | 58 +++++++++++++------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 5e576367eb2f..db17154c6acb 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -278,13 +278,14 @@ push @imports, "<nixpkgs/nixos/modules/installer/scan/not-detected.nix>"
 # For a device name like /dev/sda1, find a more stable path like
 # /dev/disk/by-uuid/X or /dev/disk/by-label/Y.
 sub findStableDevPath {
-    my ($dev) = @_;
+    my ($dev, $searchPaths) = @_;
+    $searchPaths = [ glob("/dev/disk/by-uuid/*"), glob("/dev/mapper/*"), glob("/dev/disk/by-label/*") ] unless defined $searchPaths;
     return $dev if substr($dev, 0, 1) ne "/";
     return $dev unless -e $dev;
 
     my $st = stat($dev) or return $dev;
 
-    foreach my $dev2 (glob("/dev/disk/by-uuid/*"), glob("/dev/mapper/*"), glob("/dev/disk/by-label/*")) {
+    foreach my $dev2 (@$searchPaths) {
         my $st2 = stat($dev2) or next;
         return $dev2 if $st->rdev == $st2->rdev;
     }
@@ -293,6 +294,31 @@ sub findStableDevPath {
 }
 
 
+# Given something like /dev/dm-0 spit out the dmName and underlying /dev/sdXY slave
+sub findDevUnderlyingDM {
+    my $device = shift;
+
+    if (-e $device) {
+        my $deviceName = basename(abs_path($device));
+        if (-e "/sys/class/block/$deviceName"
+            && read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet') =~ /^CRYPT-LUKS/)
+        {
+            my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
+            if (scalar @slaves == 1) {
+                my $slave = "/dev/" . basename($slaves[0]);
+                if (-e $slave) {
+                    my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
+                    chomp $dmName;
+                    return [ $dmName, $slave ]
+                }
+            }
+        }
+    }
+
+    return undef;
+}
+
+
 # Generate the swapDevices option from the currently activated swap
 # devices.
 my @swaps = read_file("/proc/swaps");
@@ -301,8 +327,13 @@ my @swapDevices;
 foreach my $swap (@swaps) {
     $swap =~ /^(\S+)\s/;
     next unless -e $1;
-    my $dev = findStableDevPath $1;
-    push @swapDevices, "{ device = \"$dev\"; }";
+    my $device = $1;
+    if (my $dmInfo = findDevUnderlyingDM($device)) {
+      $device = $dmInfo->[1];
+    }
+    # UUIDs and label aren't usable when the underlying device is randomly re-encrypted. Use partUUID instead.
+    my $dev = findStableDevPath($device, [ glob("/dev/disk/by-partuuid/*"), glob("/dev/disk/by-id/*") ]);
+    push @swapDevices, "{ device = \"$dev\"; randomEncryption = true; };";
 }
 
 
@@ -422,21 +453,10 @@ EOF
 
     # If this filesystem is on a LUKS device, then add a
     # boot.initrd.luks.devices entry.
-    if (-e $device) {
-        my $deviceName = basename(abs_path($device));
-        if (-e "/sys/class/block/$deviceName"
-            && read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet') =~ /^CRYPT-LUKS/)
-        {
-            my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
-            if (scalar @slaves == 1) {
-                my $slave = "/dev/" . basename($slaves[0]);
-                if (-e $slave) {
-                    my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
-                    chomp $dmName;
-                    $fileSystems .= "  boot.initrd.luks.devices.\"$dmName\".device = \"${\(findStableDevPath $slave)}\";\n\n";
-                }
-            }
-        }
+    if (my $dmInfo = findDevUnderlyingDM($device))
+    {
+       my ($dmName, $slave) = @$dmInfo;
+       $fileSystems .= "  boot.initrd.luks.devices.\"$dmName\".device = \"${\(findStableDevPath $slave)}\";\n\n";
     }
 }
 
