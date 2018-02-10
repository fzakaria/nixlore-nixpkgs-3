From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/55] vms module: improve documentation
Date: Sat, 10 Feb 2018 22:15:25 +0000
Message-ID: <34823.patch.92cad58de6df@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/92cad58de6dfa8f75d2857dde1821c6b3a78e691
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 32 ++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 7ff73614634d..f4a51caaec29 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -15,6 +15,10 @@ let
           ''
             IPv4 address of the guest (must be in the subnet defined by
             <replaceable>vms.ip4</replaceable>).
+
+            Will be auto-filled with a valid IP in the range if left undefined.
+            Warning: don't fill some ip4's and not others, collision checking
+            isn't supported!
           '';
       };
       ip6 = mkOption {
@@ -23,11 +27,22 @@ let
           ''
             IPv6 address of the guest (must be in the subnet defined by
             <replaceable>vms.ip6</replaceable>).
+
+            Will be auto-filled with a valid IP in the range if left undefined.
+            Warning: don't fill some ip6's and not others, collision checking
+            isn't supported!
           '';
       };
       mac = mkOption {
         type = types.str;
-        description = "MAC address of the guest.";
+        description =
+          ''
+            MAC address of the guest.
+
+            Will be auto-filled with a random MACif left undefined.
+            Warning: don't fill some mac's and not others, collision checking
+            isn't supported!
+          '';
       };
 
       persistent = mkOption {
@@ -322,7 +337,20 @@ in
     machines = mkOption {
       type = types.attrsOf (types.submodule machineOpts);
       default = {};
-      # TODO: example = ?
+      example = literalExample
+        ''
+          { nginx =
+            { memorySize = 128;
+              vcpus = 2;
+              config =
+              { services.nginx.enable = true;
+                networking.firewall.allowedTCPPorts = [ 80 ];
+              };
+            };
+          };
+          # Somewhere under, port forwarding to ''${vms.machines.nginx.ip4} and
+          # ''${vms.machines.nginx.ip6}.
+        '';
       description =
         ''
           A set of NixOS system configurations to be run as virtual machines.
