From: "Jesper Geertsen Jonsson" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Mon, 24 Feb 2020 21:34:50 +0000
Message-ID: <80984.patch.f5053ad83d25@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984/commits/f5053ad83d25dae632acba69b353a6838ce8bede
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Verifies the NAT-PMP feature.
* Asserts that the server is not reachable before port mapping.
* Tests closing ports via uPnP and NAT-PMP.
* Cleaning up the test.
---
 nixos/tests/upnp.nix | 84 ++++++++++++++++++++++++++++----------------
 1 file changed, 54 insertions(+), 30 deletions(-)

diff --git a/nixos/tests/upnp.nix b/nixos/tests/upnp.nix
index 451c8607d0eb..b5dbccac45a4 100644
--- a/nixos/tests/upnp.nix
+++ b/nixos/tests/upnp.nix
@@ -1,17 +1,20 @@
-# This tests whether UPnP port mappings can be created using Miniupnpd
-# and Miniupnpc.
+# This tests whether UPnP and NAT-PMP port mappings can be created
+# using Miniupnpd, Miniupnpc and Libnatpmp.
+#
 # It runs a Miniupnpd service on one machine, and verifies
-# a client can indeed create a port mapping using Miniupnpc. If
-# this succeeds an external client will try to connect to the port
-# mapping.
+# a machine hosting a server can indeed create and remove
+# port mappings using Miniupnpc and Libnatpmp.
+#
+# An external client will try to connect via the port
+# mapping both when opened and closed.
 
 import ./make-test-python.nix ({ pkgs, ... }:
 
 let
   internalRouterAddress = "192.168.3.1";
-  internalClient1Address = "192.168.3.2";
+  internalServerAddress = "192.168.3.2";
   externalRouterAddress = "80.100.100.1";
-  externalClient2Address = "80.100.100.2";
+  externalClientAddress = "80.100.100.2";
 in
 {
   name = "upnp";
@@ -22,13 +25,15 @@ in
   nodes =
     {
       router =
-        { pkgs, nodes, ... }:
+        # NAT router, forwarding between the server and the client
+        { pkgs, ... }:
         { virtualisation.vlans = [ 1 2 ];
           networking.nat.enable = true;
           networking.nat.internalInterfaces = [ "eth2" ];
           networking.nat.externalInterface = "eth1";
           networking.firewall.enable = true;
           networking.firewall.trustedInterfaces = [ "eth2" ];
+          networking.firewall.rejectPackets = true;
           networking.interfaces.eth1.ipv4.addresses = [
             { address = externalRouterAddress; prefixLength = 24; }
           ];
@@ -37,60 +42,79 @@ in
           ];
           services.miniupnpd = {
             enable = true;
+            upnp = true;
+            natpmp = true;
             externalInterface = "eth1";
-            internalIPs = [ "eth2" ];
+            internalIPs = [ internalRouterAddress ];
             appendConfig = ''
               ext_ip=${externalRouterAddress}
             '';
           };
         };
 
-      client1 =
-        { pkgs, nodes, ... }:
-        { environment.systemPackages = [ pkgs.miniupnpc_2 pkgs.netcat ];
-          virtualisation.vlans = [ 2 ];
+      server =
+        # Internal server, hosted behind the NAT router (inside)
+        { pkgs, ... }:
+        { virtualisation.vlans = [ 2 ];
+          environment.systemPackages = [ pkgs.miniupnpc_2 pkgs.libnatpmp ];
           networking.defaultGateway = internalRouterAddress;
           networking.interfaces.eth1.ipv4.addresses = [
-            { address = internalClient1Address; prefixLength = 24; }
+            { address = internalServerAddress; prefixLength = 24; }
           ];
           networking.firewall.enable = false;
 
           services.httpd.enable = true;
           services.httpd.virtualHosts.localhost = {
-            listen = [{ ip = "*"; port = 9000; }];
-            adminAddr = "foo@example.org";
-            documentRoot = "/tmp";
+            listen = [
+              { ip = "*"; port = 9001; }
+              { ip = "*"; port = 9002; }
+            ];
+            adminAddr = "admin@example.org";
           };
         };
 
-      client2 =
+      client =
+        # External client, connecting from a network such as the Internet (outside)
         { pkgs, ... }:
-        { environment.systemPackages = [ pkgs.miniupnpc_2 ];
-          virtualisation.vlans = [ 1 ];
+        { virtualisation.vlans = [ 1 ];
           networking.interfaces.eth1.ipv4.addresses = [
-            { address = externalClient2Address; prefixLength = 24; }
+            { address = externalClientAddress; prefixLength = 24; }
           ];
-          networking.firewall.enable = false;
         };
     };
 
   testScript =
-    { nodes, ... }:
     ''
       start_all()
 
-      # Wait for network and miniupnpd.
+      # Wait for router network and miniupnpd
       router.wait_for_unit("network-online.target")
-      # $router.wait_for_unit("nat")
       router.wait_for_unit("firewall.service")
       router.wait_for_unit("miniupnpd")
 
-      client1.wait_for_unit("network-online.target")
+      # Wait for external server
+      server.wait_for_unit("network-online.target")
+      server.wait_for_unit("httpd")
 
-      client1.succeed("upnpc -a ${internalClient1Address} 9000 9000 TCP")
+      # Wait for internal client network and ensure the server is not yet reachable
+      client.wait_for_unit("network-online.target")
+      client.fail("curl --fail http://${externalRouterAddress}:9001/")
+      client.fail("curl --fail http://${externalRouterAddress}:9002/")
 
-      client1.wait_for_unit("httpd")
-      client2.wait_until_succeeds("curl -f http://${externalRouterAddress}:9000/")
-    '';
+      # uPnP open
+      server.succeed("upnpc -a ${internalServerAddress} 9001 9001 TCP")
+      client.wait_until_succeeds("curl http://${externalRouterAddress}:9001/")
 
+      # uPnP close
+      server.succeed("upnpc -d 9001 TCP ${internalServerAddress}")
+      client.fail("curl --fail http://${externalRouterAddress}:9001/")
+
+      # NAT-PMP open
+      server.succeed("natpmpc -g ${internalRouterAddress} -a 9002 9002 TCP 3600")
+      client.wait_until_succeeds("curl http://${externalRouterAddress}:9002/")
+
+      # NAT-PMP close
+      server.succeed("natpmpc -g ${internalRouterAddress} -a 9002 9002 TCP 0")
+      client.fail("curl --fail http://${externalRouterAddress}:9002/")
+    '';
 })
