From: =?utf-8?b?TmV0aXggKEVzcGluZXQgRnJhbmPMp29pcyk=?= <dev.espinetfrancois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Tue, 27 Feb 2018 11:15:35 +0000
Message-ID: <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
In-Reply-To: <35841@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841/commits/6e78964b2cbe15ee6b73f2fa768190b5da19120c
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor refactoring to set correct options when ipv6 is disabled,
namely:
- Configure DHCP=ipv4
- deactivate linklocal addresses configuration and router advertisment
  listen

Also, improved the system by not generating 99-main if no global options
(networking.useDHCP, defaultGateways, search/domains) are configured,
this prevent breaking interfaces such as tunnels when it is not needed
(otherwise interfaces end up in the "configuring" state, see #30904).
---
 .../tasks/network-interfaces-systemd.nix      | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 2318bdd1d582..09f8718e1829 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -12,7 +12,13 @@ let
     i.ipv4.addresses
     ++ optionals cfg.enableIPv6 i.ipv6.addresses;
 
-  dhcpStr = useDHCP: if useDHCP == true || useDHCP == null then "both" else "none";
+  dhcpStr = useDHCP:
+    if useDHCP == true || useDHCP == null
+    then
+      if cfg.enableIPv6
+      then "yes"
+      else "ipv4"
+    else "no";
 
   slaves =
     concatLists (map (bond: bond.interfaces) (attrValues cfg.bonds))
@@ -53,20 +59,27 @@ in
     systemd.network =
       let
         domains = cfg.search ++ (optional (cfg.domain != null) cfg.domain);
-        genericNetwork = override:
-          let gateway = optional (cfg.defaultGateway != null) cfg.defaultGateway.address
+        defaultGateways = optional (cfg.defaultGateway != null) cfg.defaultGateway.address
             ++ optional (cfg.defaultGateway6 != null) cfg.defaultGateway6.address;
-          in {
+        genericNetwork = override:
+          {
             DHCP = override (dhcpStr cfg.useDHCP);
-          } // optionalAttrs (gateway != [ ]) {
-            gateway = override gateway;
+          } // optionalAttrs (defaultGateways != [ ]) {
+            gateway = override defaultGateways;
           } // optionalAttrs (domains != [ ]) {
             domains = override domains;
+          } // optionalAttrs (! cfg.enableIPv6) {
+            # if IPv6 is disabled, we shoud define additionnal attributes
+            # see https://github.com/coreos/bugs/issues/1419
+            networkConfig.LinkLocalAddressing = "no";
+            networkConfig.IPv6AcceptRA = "no";
           };
       in mkMerge [ {
         enable = true;
-        networks."99-main" = genericNetwork mkDefault;
       }
+      (mkIf (domains  != [ ] || defaultGateways != [ ] || cfg.useDHCP)  {
+        networks."99-main" = genericNetwork mkDefault;
+      })
       (mkMerge (flip map interfaces (i: {
         netdevs = mkIf i.virtual ({
           "40-${i.name}" = {
