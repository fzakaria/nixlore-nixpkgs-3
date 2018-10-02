From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/initrd.network: support predictable interface names
Date: Tue, 02 Oct 2018 15:57:41 +0000
Message-ID: <47664.patch.76127833bd24@nixpkgs.nixlore.dev>
In-Reply-To: <47664@nixpkgs.nixlore.dev>
References: <47664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47664/commits/76127833bd241e39339777d481bc552215668e98
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `initrd.network.enable` and `networking.usePredictableInterfaceNames`
are enabled, apply predictable interface naming in initrd.

This also fixes a bug:
Previously, setting `initrd.network.enable` effectively disabled option
`networking.usePredictableInterfaceNames`.
Reason: Interfaces brought up in initrd are not renamed by udev in boot
stage 2. So the unpredictable names assigned in initrd remained
unchanged after booting.

Implementation notes:
udhcpc uses eth0 as the default interface.
When predictable names are enabled, use the lexicographically
first Ethernet interface (en*) instead.
---
 nixos/modules/system/boot/initrd-network.nix | 11 ++++++-
 nixos/release-combined.nix                   |  2 ++
 nixos/tests/predictable-interface-names.nix  | 30 ++++++++++++++++----
 3 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 384ae909b701..9fe870742b95 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -76,6 +76,11 @@ in
 
     boot.initrd.kernelModules = [ "af_packet" ];
 
+    boot.initrd.extraUdevRulesCommands = mkIf config.networking.usePredictableInterfaceNames ''
+      cp -v ${pkgs.systemd}/lib/udev/rules.d/75-net-description.rules $out/
+      cp -v ${pkgs.path}/nixos/modules/services/hardware/80-net-setup-link.rules $out/
+    '';
+
     boot.initrd.extraUtilsCommands = ''
       copy_bin_and_libs ${pkgs.mkinitcpio-nfs-utils}/bin/ipconfig
     '';
@@ -103,8 +108,12 @@ in
           done
 
           # Acquire a DHCP lease.
+          iface="${optionalString config.networking.usePredictableInterfaceNames
+            "--interface $(cd /sys/class/net; printf en*)"
+          }"
           echo "acquiring IP address via DHCP..."
-          udhcpc --quit --now --script ${udhcpcScript} ${udhcpcArgs} && hasNetwork=1
+          # The interface can be overriden in `udhcpcArgs`
+          udhcpc --quit --now $iface --script ${udhcpcScript} ${udhcpcArgs} && hasNetwork=1
         fi
       ''
 
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 66b253c230f1..becdc2d5cac4 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -121,6 +121,8 @@ in rec {
         (all nixos.tests.predictable-interface-names.unpredictable)
         (all nixos.tests.predictable-interface-names.predictableNetworkd)
         (all nixos.tests.predictable-interface-names.unpredictableNetworkd)
+        (all nixos.tests.predictable-interface-names.predictableInitrdNetwork)
+        (all nixos.tests.predictable-interface-names.unpredictableInitrdNetwork)
         (all nixos.tests.printing)
         (all nixos.tests.proxy)
         (all nixos.tests.sddm.default)
diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index c681230aeb23..303811900377 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -2,11 +2,14 @@
 
 let
   inherit (import ../lib/testing.nix { inherit system; }) makeTest pkgs;
-in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
-  name = pkgs.lib.optionalString (!predictable) "un" + "predictable"
-       + pkgs.lib.optionalString withNetworkd "Networkd";
+  inherit (pkgs) lib;
+in lib.listToAttrs (map ({ predictable, withNetworkd ? false, withInitrdNetwork ? false }: rec {
+  name = lib.optionalString (!predictable) "un" + "predictable"
+       + lib.optionalString withNetworkd "Networkd"
+       + lib.optionalString withInitrdNetwork "InitrdNetwork";
+
   value = makeTest {
-    name = "${if predictable then "" else "un"}predictableInterfaceNames${if withNetworkd then "-with-networkd" else ""}";
+    name = builtins.replaceStrings ["predictable"] ["predictableInterfaceNames"] name;
     meta = {};
 
     machine = { lib, ... }: {
@@ -14,6 +17,14 @@ in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
       networking.usePredictableInterfaceNames = lib.mkForce predictable;
       networking.useNetworkd = withNetworkd;
       networking.dhcpcd.enable = !withNetworkd;
+      boot.initrd.network.enable = withInitrdNetwork;
+
+      # Ensure initrd DHCP works with predictable names.
+      # Use the same method as in tests/initrd-network.nix
+      boot.initrd.network.postCommands = lib.mkIf (predictable && !withNetworkd && withInitrdNetwork) ''
+        ip addr | grep 10.0.2.15 || exit 1
+        ping -c1 10.0.2.2 || exit 1
+      '';
     };
 
     testScript = ''
@@ -22,4 +33,13 @@ in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
       $machine->fail("ip link show ${if predictable then "eth0" else "ens3"}");
     '';
   };
-}) [[true false] [true false]])
+}) [
+  { predictable = true; }
+  { predictable = false; }
+
+  { withNetworkd = true; predictable = true; }
+  { withNetworkd = true; predictable = false; }
+
+  { withInitrdNetwork = true; predictable = true; }
+  { withInitrdNetwork = true; predictable = false; }
+])
