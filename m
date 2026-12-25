From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/babeld: fix rp_filter for interface names with dots
Date: Fri, 25 Dec 2026 22:50:00 +0000
Message-ID: <607426.patch.2b0601bd0220@nixpkgs.nixlore.dev>
In-Reply-To: <607426@nixpkgs.nixlore.dev>
References: <607426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607426/commits/2b0601bd0220bdd6f8c6aaa703530f4e58f1c806
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-sysctl converts the dots in a key to slashes to get the path
under /proc/sys. For an interface such as the VLAN eth0.100, this also
converted the dot in the interface name, so rp_filter was never applied:

  Couldn't write '0' to 'net/ipv4/conf/eth0/100/rp_filter', ignoring: No such file or directory

Write that dot as a slash, which systemd-sysctl converts back to a dot.
---
 nixos/modules/services/networking/babeld.nix | 3 ++-
 nixos/tests/babeld.nix                       | 8 ++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
index 97c0a16f7e14..f61ac74844c4 100644
--- a/nixos/modules/services/networking/babeld.nix
+++ b/nixos/modules/services/networking/babeld.nix
@@ -101,7 +101,8 @@ in
       "net.ipv4.conf.all.rp_filter" = 0;
     }
     // lib.mapAttrs' (
-      ifname: _: lib.nameValuePair "net.ipv4.conf.${ifname}.rp_filter" (lib.mkDefault 0)
+      ifname: _:
+      lib.nameValuePair "net.ipv4.conf.${lib.replaceString "." "/" ifname}.rp_filter" (lib.mkDefault 0)
     ) config.services.babeld.interfaces;
 
     systemd.services.babeld = {
diff --git a/nixos/tests/babeld.nix b/nixos/tests/babeld.nix
index 4f536de2a7a5..c868e5916236 100644
--- a/nixos/tests/babeld.nix
+++ b/nixos/tests/babeld.nix
@@ -59,6 +59,11 @@
           useDHCP = false;
           firewall.enable = false;
 
+          vlans."eth2.100" = {
+            id = 100;
+            interface = "eth2";
+          };
+
           interfaces."eth1" = {
             ipv4.addresses = lib.mkForce [
               {
@@ -96,6 +101,7 @@
             hello-interval = 1;
             type = "wired";
           };
+          interfaces."eth2.100".type = "wired";
           extraConfig = ''
             local-port-readwrite 33123
 
@@ -196,6 +202,8 @@
     local_router.wait_for_unit("babeld.service")
     remote_router.wait_for_unit("babeld.service")
 
+    local_router.wait_until_succeeds("grep -qx 0 /proc/sys/net/ipv4/conf/eth2.100/rp_filter")
+
     local_router.wait_until_succeeds("ip route get 192.168.30.1")
     local_router.wait_until_succeeds("ip route get 2001:db8:30::1")
 
