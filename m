From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Test veth-pairs with containers.
Date: Sun, 21 Feb 2016 17:42:20 +0000
Message-ID: <13181.patch.1b7558dd19f6@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181/commits/1b7558dd19f6490972a7f16da6a64879bfedf841
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers.nix | 68 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/nixos/tests/containers.nix b/nixos/tests/containers.nix
index 905f8f0d6a3f..7a59732d0764 100644
--- a/nixos/tests/containers.nix
+++ b/nixos/tests/containers.nix
@@ -12,6 +12,15 @@ import ./make-test.nix ({ pkgs, ...} : {
       virtualisation.writableStore = true;
       virtualisation.memorySize = 768;
 
+      networking.veths = {
+        "routeroutside" = {
+          peername = "routerinside";
+        };
+      };
+      networking.interfaces.routeroutside = {
+        ip4 = [{ address = "10.232.130.1"; prefixLength = 24; }];
+      };
+
       containers.webserver =
         { privateNetwork = true;
           hostAddress = "10.231.136.1";
@@ -24,6 +33,17 @@ import ./make-test.nix ({ pkgs, ...} : {
             };
         };
 
+      containers.router = {
+        interfaces = [ "routerinside" ];
+        config = {
+          environment.systemPackages = [ pkgs.psmisc ];
+          networking.interfaces.routerinside = {
+            ip4 = [{ address = "10.232.130.2"; prefixLength = 24; }];
+          };
+          networking.firewall.allowPing = true;
+        };
+      };
+
       virtualisation.pathsInNixDB = [ pkgs.stdenv ];
     };
 
@@ -52,6 +72,54 @@ import ./make-test.nix ({ pkgs, ...} : {
         $machine->fail("nixos-container destroy webserver");
       };
 
+      subtest "container router", sub {
+        $machine->execute("systemctl -l |grep router >&2");
+        # Start the router
+        #$machine->succeed("ip link add name router type veth peer name #routerinside >&2");
+        #$machine->succeed("ip link set router up >&2");
+        #$machine->succeed("ip link set routerinside up >&2");
+        #$machine->succeed("ip a add 10.232.130.1/24 dev router >&2");
+
+        $machine->succeed("systemctl list-dependencies container\@router >&2");
+        $machine->succeed("systemctl list-dependencies container\@router |grep routeroutside >&2");
+
+        $machine->succeed("ip link >&2");
+        $machine->succeed("ip link show dev routerinside >&2");
+        $machine->succeed("nixos-container start router");
+
+        # Check that pinging the router works
+        $machine->succeed("ping -n -c 2 10.232.130.2 >&2");
+
+        $machine->succeed("ip link >&2");
+        $machine->fail("ip link show dev routerinside >&2");
+
+        $machine->succeed("nixos-container stop router");
+
+        $machine->execute("systemctl status -l -n 20 routeroutside-netdev.service >&2");
+
+        $machine->succeed("ip link >&2");
+        $machine->fail("ip link show dev routerinside >&2");
+
+        $machine->succeed("systemctl stop routeroutside-netdev >&2");
+
+        $machine->execute("systemctl status -l -n 20 routeroutside-netdev.service >&2");
+        $machine->execute("ip link >&2");
+
+        $machine->execute("sleep 10");
+
+        $machine->succeed("nixos-container start router");
+
+        $machine->succeed("systemctl status -l -n 20 routeroutside-netdev.service >&2");
+        $machine->execute("ip a >&2");
+        $machine->execute("nixos-container run router -- ip a >&2");
+
+        $machine->succeed("ping -n -c 2 10.232.130.2 >&2");
+        $machine->succeed("nixos-container stop router");
+
+        $machine->execute("ip link show dev routerinside >&2");
+        $machine->execute("ip link >&2");
+      };
+
       subtest "imperative containers", sub {
         # Make sure we have a NixOS tree (required by ‘nixos-container create’).
         $machine->succeed("PAGER=cat nix-env -qa -A nixos.hello >&2");
