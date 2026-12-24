From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] nixos/network-interfaces: don't warn about per-interface sysctls at boot
Date: Thu, 24 Dec 2026 09:06:32 +0000
Message-ID: <606823.patch.bb41cff72fe9@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/bb41cff72fe9923361fc9d53ddda4edd2737aea1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090632.0oEUi_X6XErF4NjVb3CebXZR9LKROL2gmU-72tpCc1Y@z>

Each entry in networking.interfaces adds its proxy_arp and use_tempaddr
keys to sysctl.d. At boot, systemd-sysctl.service usually runs before
the interface exists. It then logs a warning for each key, for example

  Couldn't write '0' to 'net/ipv4/conf/enp0s31f6/proxy_arp', ignoring: No such file or directory

The failed write is harmless, because systemd's 99-systemd.rules runs
systemd-sysctl again for each new network interface. Prefix the keys
with "-" so that systemd-sysctl logs the early failure at debug level
instead.

Defining a key without the prefix in boot.kernel.sysctl, such as
"net.ipv4.conf.eth0.proxy_arp", now overrides the value from
networking.interfaces. Previously the two definitions conflicted at
evaluation time.
---
 nixos/modules/tasks/network-interfaces.nix       | 6 ++++--
 nixos/tests/networking/networkd-and-scripted.nix | 7 +++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 7a22a45548f4..8171a5aa6ca0 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1800,9 +1800,11 @@ in
       # networkmanager falls back to "/proc/sys/net/ipv6/conf/default/use_tempaddr"
       "net.ipv6.conf.default.use_tempaddr" = tempaddrValues.${cfg.tempAddresses}.sysctl;
     }
+    # At boot, systemd-sysctl usually runs before the interface exists. The "-"
+    # prefix keeps the expected write failures from being logged as warnings.
     // listToAttrs (
       forEach interfaces (
-        i: nameValuePair "net.ipv4.conf.${replaceStrings [ "." ] [ "/" ] i.name}.proxy_arp" i.proxyARP
+        i: nameValuePair "-net.ipv4.conf.${replaceStrings [ "." ] [ "/" ] i.name}.proxy_arp" i.proxyARP
       )
     )
     // listToAttrs (
@@ -1812,7 +1814,7 @@ in
           opt = i.tempAddress;
           val = tempaddrValues.${opt}.sysctl;
         in
-        nameValuePair "net.ipv6.conf.${replaceStrings [ "." ] [ "/" ] i.name}.use_tempaddr" val
+        nameValuePair "-net.ipv6.conf.${replaceStrings [ "." ] [ "/" ] i.name}.use_tempaddr" val
       )
     );
 
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index ac0970728701..271b1f808715 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1145,6 +1145,7 @@ let
           virtualOwner = null;
           mtu = 1342;
           macAddress = "02:de:ad:be:ef:01";
+          proxyARP = true;
         };
         networking.interfaces.tun0 = {
           ipv4.addresses = [
@@ -1206,6 +1207,12 @@ let
             for interface, expected_group in [("tap0", "-1"), ("tun0", "-1"), ("tun1", "0")]:
                 actual_group = machine.succeed(f"cat /sys/class/net/{interface}/group").strip()
                 assert expected_group == actual_group, f"{interface} group: expect {expected_group}, got {actual_group}"
+        with subtest("Test per-interface sysctls are applied without warnings"):
+            # The kernel default is 0, so 1 shows that the "-" prefixed key was applied.
+            machine.wait_until_succeeds("grep -qx 1 /proc/sys/net/ipv4/conf/tap0/proxy_arp")
+            warnings = machine.succeed("journalctl -b -t systemd-sysctl -p warning -o cat")
+            for interface in ["tap0", "tun0", "tun1"]:
+                assert interface not in warnings, f"systemd-sysctl warned about {interface}:\n{warnings}"
       '' # network-addresses-* only exist in scripted networking
       + lib.optionalString (!networkd) ''
         with subtest("Test interfaces' addresses clean up"):
