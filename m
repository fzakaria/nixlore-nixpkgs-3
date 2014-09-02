From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/network-interfaces: Pick the best default gateway interface
Date: Tue, 02 Sep 2014 04:13:41 +0000
Message-ID: <3929.patch.957b68efb400@nixpkgs.nixlore.dev>
In-Reply-To: <3929@nixpkgs.nixlore.dev>
References: <3929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3929/commits/957b68efb40015b9f8bddfbce9da88c89ab7540f
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 0ff3546ffb49..c0752f7934f6 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -21,7 +21,7 @@ let
     (fold (num: _: num / 2) (ipToInt address) (range 1 (32-prefixLength)))
     (range 1 (32-prefixLength));
 
-  gatewayInterfaces = flatten (flip mapAttrsToList cfg.interfaces (name: data:
+  unsortedGatewayInterfaces = flatten (flip mapAttrsToList cfg.interfaces (name: data:
     if any ({ address, prefixLength, ... }:
         subnetOf address prefixLength == subnetOf cfg.defaultGateway prefixLength
       )
@@ -29,9 +29,13 @@ let
         address = data.ipAddress;
         prefixLength = data.prefixLength;
       })
-    then name else [ ]
+    then { inherit name prefixLength; } else [ ]
   ));
 
+  gatewayInterfaces = flip sort unsortedGatewayInterfaces (a: b:
+    a.prefixLength < b.prefixLength
+  );
+
   addrOpts = v:
     assert v == 4 || v == 6;
     {
@@ -568,7 +572,7 @@ in
 
     assertions = [
       {
-        assertion = cfg.defaultGateway != null -> length gatewayInterfaces == 1;
+        assertion = cfg.defaultGateway != null -> gatewayInterfaces != [ ];
         message = "Could not determine which interface communicates to the default gateway.";
       }
       ] ++ flatten (flip map interfaces (i: [ {
@@ -680,7 +684,7 @@ in
               };
             routes = i.routes4 ++ optionals cfg.enableIPv6 i.routes6
               ++ optional (gatewayInterfaces != [ ]
-                && i.name == head gatewayInterfaces) {
+                && i.name == (head gatewayInterfaces).name) {
                   address = "default";
                   type = null;
                   via = cfg.defaultGateway;
