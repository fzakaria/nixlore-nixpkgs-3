From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos.test.cjdns: fix test to conform to new config format
Date: Fri, 10 Feb 2017 18:33:32 +0000
Message-ID: <22637.patch.944ca98616bc@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637/commits/944ca98616bc6e92bdea6c4f14bbbd4e0a472835
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cjdns.nix | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/cjdns.nix b/nixos/tests/cjdns.nix
index f32ec52dfc26..e56a79b499df 100644
--- a/nixos/tests/cjdns.nix
+++ b/nixos/tests/cjdns.nix
@@ -6,7 +6,7 @@ let
 
   basicConfig =
     { config, pkgs, ... }:
-    { services.cjdns.enable = true;
+    { services.cjdns.networks.test.enable = true;
 
       # Turning off DHCP isn't very realistic but makes
       # the sequence of address assignment less stochastic.
@@ -34,7 +34,11 @@ import ./make-test.nix ({ pkgs, ...} : {
         { config, ... }:
         { imports = [ basicConfig ];
 
-          services.cjdns.ETHInterface.bind = "eth1";
+          services.cjdns.networks.test.ETHInterfaces = [
+            {
+              bind = "eth1";
+            }
+          ];
 
           services.httpd.enable = true;
           services.httpd.adminAddr = "foo@example.org";
@@ -51,14 +55,14 @@ import ./make-test.nix ({ pkgs, ...} : {
 
           networking.interfaces.eth1.ipAddress = "192.168.0.2";
 
-          services.cjdns =
-            { UDPInterface =
+          services.cjdns.networks.test =
+            { UDPInterfaces = [
                 { bind = "0.0.0.0:1024";
                   connectTo."192.168.0.1:1024" =
                     { password = carolPassword;
                       publicKey = carolPubKey;
                     };
-                };
+                }];
             };
         };
 
@@ -71,17 +75,25 @@ import ./make-test.nix ({ pkgs, ...} : {
           in
           { imports = [ basicConfig ];
 
-          environment.etc."cjdns.keys".text = ''
+          environment.etc."cjdns-test.keys".text = ''
             CJDNS_PRIVATE_KEY=${carolKey}
             CJDNS_ADMIN_PASSWORD=FOOBAR
           '';
 
           networking.interfaces.eth1.ipAddress = "192.168.0.1";
 
-          services.cjdns =
+          services.cjdns.networks.test =
             { authorizedPasswords = [ carolPassword ];
-              ETHInterface.bind = "eth1";
-              UDPInterface.bind = "192.168.0.1:1024";
+              ETHInterfaces = [
+                {
+                  bind = "eth1";
+                }
+              ];
+              UDPInterfaces = [
+                {
+                  bind = "192.168.0.1:1024";
+                }
+              ];
             };
           networking.firewall.allowedUDPPorts = [ 1024 ];
         };
@@ -92,13 +104,13 @@ import ./make-test.nix ({ pkgs, ...} : {
     ''
       startAll;
 
-      $alice->waitForUnit("cjdns.service");
-      $bob->waitForUnit("cjdns.service");
-      $carol->waitForUnit("cjdns.service");
+      $alice->waitForUnit("cjdns-test.service");
+      $bob->waitForUnit("cjdns-test.service");
+      $carol->waitForUnit("cjdns-test.service");
 
       sub cjdnsIp {
           my ($machine) = @_;
-          my $ip = (split /[ \/]+/, $machine->succeed("ip -o -6 addr show dev tun0"))[3];
+          my $ip = (split /[ \/]+/, $machine->succeed("ip -o -6 addr show dev test"))[3];
           $machine->log("has ip $ip");
           return $ip;
       }
