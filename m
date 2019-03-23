From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: deduplicate installed firewall rules
Date: Sat, 23 Mar 2019 08:33:10 +0000
Message-ID: <58167.patch.faf4c1f5dead@nixpkgs.nixlore.dev>
In-Reply-To: <58167@nixpkgs.nixlore.dev>
References: <58167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58167/commits/faf4c1f5dead8b6c2bc6a92e454b610612fe16e6
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When there are multiple statements adding an overlapping set of rules
(e.g. opening a TCP port) there will no longer be multiple rules for
those. It could easily happen that you'd end up with multiple allow
statements for the very same port due to the way your custom
modules/files are structured.
---
 .../modules/services/networking/firewall.nix  | 16 ++++++++------
 nixos/tests/firewall.nix                      | 21 +++++++++++++++++++
 2 files changed, 31 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index aba64e4f60ff..40894ca032cb 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -38,6 +38,10 @@ let
 
   cfg = config.networking.firewall;
 
+  uniqueListOf = type: let
+    elemType = types.listOf type;
+  in elemType // { merge = loc: defs: unique (elemType.merge loc defs); };
+
   inherit (config.boot.kernelPackages) kernel;
 
   kernelHasRPFilter = ((kernel.config.isEnabled or (x: false)) "IP_NF_MATCH_RPFILTER") || (kernel.features.netfilterRPFilter or false);
@@ -263,29 +267,29 @@ let
 
   commonOptions = {
     allowedTCPPorts = mkOption {
-      type = types.listOf types.int;
+      type = with types; uniqueListOf port;
       default = [ ];
       example = [ 22 80 ];
       description =
-        '' 
+        ''
           List of TCP ports on which incoming connections are
           accepted.
         '';
     };
 
     allowedTCPPortRanges = mkOption {
-      type = types.listOf (types.attrsOf types.int);
+      type = with types; uniqueListOf (types.attrsOf port);
       default = [ ];
       example = [ { from = 8999; to = 9003; } ];
       description =
-        '' 
+        ''
           A range of TCP ports on which incoming connections are
           accepted.
         '';
     };
 
     allowedUDPPorts = mkOption {
-      type = types.listOf types.int;
+      type = with types; uniqueListOf port;
       default = [ ];
       example = [ 53 ];
       description =
@@ -295,7 +299,7 @@ let
     };
 
     allowedUDPPortRanges = mkOption {
-      type = types.listOf (types.attrsOf types.int);
+      type = with types; uniqueListOf (attrsOf port);
       default = [ ];
       example = [ { from = 60000; to = 61000; } ];
       description =
diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index fcf758910e00..43b0258a8b3b 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -31,6 +31,20 @@ import ./make-test.nix ( { pkgs, ... } : {
           services.httpd.adminAddr = "foo@example.org";
           networking.firewall.enable = false;
         };
+
+      duplicatePortsAllowed = {
+        imports = [
+          ({ ... }: {
+            networking.firewall.enable = true;
+            networking.firewall.allowedTCPPorts = [ 8080 ];
+            networking.firewall.allowedUDPPorts = [ 5353 ];
+          })
+          ({ ... }: {
+            networking.firewall.allowedTCPPorts = [ 8080 ];
+            networking.firewall.allowedUDPPorts = [ 5353 ];
+          })
+        ];
+      };
     };
 
   testScript = { nodes, ... }: let
@@ -38,6 +52,7 @@ import ./make-test.nix ( { pkgs, ... } : {
   in ''
     $walled->start;
     $attacker->start;
+    $duplicatePortsAllowed->start;
 
     $walled->waitForUnit("firewall");
     $walled->waitForUnit("httpd");
@@ -61,5 +76,11 @@ import ./make-test.nix ( { pkgs, ... } : {
     # Check whether activation of a new configuration reloads the firewall.
     $walled->succeed("${newSystem}/bin/switch-to-configuration test 2>&1" .
                      " | grep -qF firewall.service");
+
+    # On the host with duplicate allowed port lines there should only be one
+    # rule per port
+    $duplicatePortsAllowed->waitForUnit("firewall");
+    $duplicatePortsAllowed->succeed("test 1 -eq \$(iptables-save | grep --count -- '-A nixos-fw -p tcp -m tcp --dport 8080')");
+    $duplicatePortsAllowed->succeed("test 1 -eq \$(iptables-save | grep --count -- '-A nixos-fw -p udp -m udp --dport 5353')");
   '';
 })
