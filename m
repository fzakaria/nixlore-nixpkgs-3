From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] networking: add veth pairs via nix config
Date: Sun, 21 Feb 2016 17:42:16 +0000
Message-ID: <13181.patch.b81d0c5d9fb1@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181/commits/b81d0c5d9fb12062050c1ef5dc9c313e0a5a9dc1
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to define veth pairs and use them in other network components or
with containers and network namespaces.

One issue I didn't yet manage to solve: When releasing veths from network
namespaces, the devices are gone. But the systemd-unit doesn't recognize this.
It only detects the -netdev job as failed when the stop fails (which fails as
the device is already gone).

Because of this it is not possible to use these veth pairs with containers
without manual intervention. Or maybe it works with a clever definition of
unit-dependencies?
---
 .../tasks/network-interfaces-scripted.nix     | 22 ++++++++
 nixos/modules/tasks/network-interfaces.nix    | 29 ++++++++++-
 nixos/release.nix                             |  2 +
 nixos/tests/networking.nix                    | 50 +++++++++++++++++++
 4 files changed, 101 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 328d94cbb05c..c4c65afab84a 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -331,6 +331,27 @@ in
             '';
           });
 
+        createVethPair = n: v: nameValuePair "${n}-netdev"
+          ({
+            description = "Veth Pair ${n}";
+            wantedBy = [ "network.target" (subsystemDevice n) ];
+            after = [ "network-pre.target" ];
+            before = [ "network-interfaces.target" (subsystemDevice n) ];
+            serviceConfig.type = "oneshot";
+            serviceConfig.RemainAfterExit = true;
+            path = [ pkgs.iproute ];
+            script = ''
+              # Remove Dead Interfaces
+              ip link show "${n}" >/dev/null 2>&1 && ip link delete "${n}"
+              ip link add name "${n}" type veth peer name "${v.peername}"
+              ip link set "${n}" up
+              ip link set "${v.peername}" up
+            '';
+            postStop = ''
+              ip link delete "${n}"
+            '';
+          });
+
       in listToAttrs (
            map configureAddrs interfaces ++
            map createTunDevice (filter (i: i.virtual) interfaces))
@@ -339,6 +360,7 @@ in
          // mapAttrs' createMacvlanDevice cfg.macvlans
          // mapAttrs' createSitDevice cfg.sits
          // mapAttrs' createVlanDevice cfg.vlans
+         // mapAttrs' createVethPair cfg.veths
          // {
            "network-setup" = networkSetup;
            "network-local-commands" = networkLocalCommands;
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a967fc77e686..30191359a944 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -265,9 +265,9 @@ in
         generate a random 32-bit ID using the following commands:
 
         <literal>cksum /etc/machine-id | while read c rest; do printf "%x" $c; done</literal>
-        
+
         (this derives it from the machine-id that systemd generates) or
-        
+
         <literal>head -c4 /dev/urandom | od -A none -t x4</literal>
       '';
     };
@@ -612,6 +612,31 @@ in
       };
     };
 
+    networking.veths = mkOption {
+      default = { };
+      example = {
+        veth0 = {
+          peername = "veth0-peer";
+        };
+        container0 = {
+          peername = "container0-inside";
+        };
+      };
+      description = ''
+        This option allows you to define veth-pairs which are virtual network interfaces that are pair-wise connected. One side can be placed in a network namespace like a container.
+      '';
+
+      type = types.attrsOf types.optionSet;
+
+      options = {
+        peername = mkOption {
+          example = "veth0-peer";
+          type = types.string;
+          description = "Name of the other end of the veth pair.";
+        };
+      };
+    };
+
     networking.useDHCP = mkOption {
       type = types.bool;
       default = true;
diff --git a/nixos/release.nix b/nixos/release.nix
index 40a2879e3962..335a4e3683c4 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -266,6 +266,7 @@ in rec {
   tests.networking.networkd.macvlan = callTest tests/networking.nix { networkd = true; test = "macvlan"; };
   tests.networking.networkd.sit = callTest tests/networking.nix { networkd = true; test = "sit"; };
   tests.networking.networkd.vlan = callTest tests/networking.nix { networkd = true; test = "vlan"; };
+  #tests.networking.networkd.veth = callTest tests/networking.nix { networkd = true; test = "veth"; };
   tests.networking.scripted.static = callTest tests/networking.nix { networkd = false; test = "static"; };
   tests.networking.scripted.dhcpSimple = callTest tests/networking.nix { networkd = false; test = "dhcpSimple"; };
   tests.networking.scripted.dhcpOneIf = callTest tests/networking.nix { networkd = false; test = "dhcpOneIf"; };
@@ -274,6 +275,7 @@ in rec {
   tests.networking.scripted.macvlan = callTest tests/networking.nix { networkd = false; test = "macvlan"; };
   tests.networking.scripted.sit = callTest tests/networking.nix { networkd = false; test = "sit"; };
   tests.networking.scripted.vlan = callTest tests/networking.nix { networkd = false; test = "vlan"; };
+  tests.networking.scripted.veth = callTest tests/networking.nix { networkd = false; test = "veth"; };
   # TODO: put in networking.nix after the test becomes more complete
   tests.networkingProxy = callTest tests/networking-proxy.nix {};
   tests.nfs3 = callTest tests/nfs.nix { version = 3; };
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 6a7f63702c41..b05ae4ae2169 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -385,6 +385,56 @@ import ./make-test.nix ({ pkgs, networkd, test, ... }:
             $client2->succeed("ip addr show dev vlan >&2");
           '';
       };
+      veth = {
+        name = "veth";
+        nodes.node = { config, pkgs, ... }: {
+          virtualisation.vlans = [ 1 ];
+          networking = {
+            useNetworkd = networkd;
+            firewall.allowPing = true;
+            veths = {
+              veth0 = { peername = "veth0peer"; };
+            };
+            interfaces.veth0.ip4 = [{ address = "192.168.10.1"; prefixLength = 24; }];
+          };
+        };
+        testScript = { nodes, ... }:
+          ''
+            startAll;
+
+            $node->waitForUnit("network.target");
+
+            #$node->waitForUnit("veth0-netdev.service");
+
+            $node->execute("systemctl -l |grep veth0 >&2");
+
+            $node->succeed("ip link show veth0 >&2");
+            $node->succeed("ip link show veth0peer >&2");
+            $node->succeed("ip a show dev veth0 >&2");
+
+            $node->succeed("ip netns add test >&2");
+            $node->succeed("ip link set veth0peer netns test >&2");
+            $node->succeed("ip netns exec test ip a add 192.168.10.2/24 dev veth0peer >&2");
+            $node->succeed("ip netns exec test ip link set veth0peer up >&2");
+            $node->succeed("ip netns list >&2");
+            $node->succeed("ip -4 a >&2");
+            $node->succeed("ip netns exec test ip -4 a >&2");
+            $node->succeed("ip -4 r >&2");
+            $node->succeed("ip netns exec test ip -4 r >&2");
+            $node->succeed("ip netns exec test ping -n -c 2 192.168.10.1 >&2");
+            $node->succeed("ping -n -c 2 192.168.10.2 >&2");
+
+            $node->succeed("ip netns delete test >&2");
+            $node->execute("systemctl -l |grep veth0 >&2");
+
+            $node->execute("systemctl status network-addresses-veth0 >&2");
+            $node->execute("systemctl status network-link-veth0 >&2");
+            $node->execute("systemctl status veth0-netdev >&2");
+
+            $node->execute("ip link >&2");
+            $node->fail("ip link show veth0 >&2");
+          '';
+      };
     };
     case = testCases.${test};
   in case // {
