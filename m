From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/tests/initrd-network-ssh: also test predictable interface names
Date: Sun, 22 Apr 2018 09:26:52 +0000
Message-ID: <39329.patch.2773c62d053e@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/2773c62d053e76dbec1f7b5ef2beb9baeef620ff
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because now interfaces are already renamed in stage 1
---
 nixos/release.nix                          |   2 +-
 nixos/tests/initrd-network-ssh/default.nix | 123 ++++++++++++---------
 2 files changed, 71 insertions(+), 54 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index b25c684ff47a..5397cb31f644 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -314,7 +314,7 @@ in rec {
   tests.hydra = callTest tests/hydra {};
   tests.i3wm = callTest tests/i3wm.nix {};
   tests.iftop = callTest tests/iftop.nix {};
-  tests.initrd-network-ssh = callTest tests/initrd-network-ssh {};
+  tests.initrd-network-ssh = callSubTests tests/initrd-network-ssh {};
   tests.installer = callSubTests tests/installer.nix {};
   tests.influxdb = callTest tests/influxdb.nix {};
   tests.ipv6 = callTest tests/ipv6.nix {};
diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
index b2209f297a4f..6222a4c9c856 100644
--- a/nixos/tests/initrd-network-ssh/default.nix
+++ b/nixos/tests/initrd-network-ssh/default.nix
@@ -1,59 +1,76 @@
-import ../make-test.nix ({ lib, ... }:
+{ system ? builtins.currentSystem }:
 
-{
-  name = "initrd-network-ssh";
-  meta = with lib.maintainers; {
-    maintainers = [ willibutz ];
-  };
+let
+  inherit (import ../../lib/testing.nix { inherit system; }) makeTest pkgs;
+in
+  with pkgs; lib.listToAttrs ( map (predictable: {
 
-  nodes = with lib; rec {
-    server =
-      { config, ... }:
-      {
-        boot.kernelParams = [
-          "ip=${config.networking.primaryIPAddress}:::255.255.255.0::eth1:none"
-        ];
-        boot.initrd.network = {
-          enable = true;
-          ssh = {
-            enable = true;
-            authorizedKeys = [ "${readFile ./openssh.pub}" ];
-            port = 22;
-            hostRSAKey = ./dropbear.priv;
-          };
-        };
-        boot.initrd.preLVMCommands = ''
-          while true; do
-            if [ -f fnord ]; then
-              poweroff
-            fi
-            sleep 1
-          done
-        '';
+    name = if predictable then "predictable" else "unpredictable";
+
+    value = makeTest {
+      name = "initrd-network-ssh"+ lib.optionalString predictable "predictable";
+      meta = with lib.maintainers; {
+        maintainers = [ willibutz xeji ];
       };
 
-    client =
-      { config, ... }:
-      {
-        environment.etc.knownHosts = {
-          text = concatStrings [
-            "server,"
-            "${toString (head (splitString " " (
-              toString (elemAt (splitString "\n" config.networking.extraHosts) 2)
-            )))} "
-            "${readFile ./dropbear.pub}"
-          ];
-        };
+      nodes = with lib;
+        let interface2 = if predictable then "ens4" else "eth1";
+        in rec {
+        server =
+          { config, ... }:
+          {
+            # for stateVersion < 18.09 this doesn't make a difference in initrd
+            system.stateVersion = "18.09";
+            networking.usePredictableInterfaceNames = mkForce predictable;
+            boot.kernelParams = [
+              "ip=${config.networking.primaryIPAddress}:::255.255.255.0::${interface2}:none"
+            ];
+            boot.initrd.network = {
+              enable = true;
+              # for initrd networking with predictable interface names,
+              # udhcpc must be given the name as an argument
+              udhcpc.extraArgs = [ (lib.optionalString predictable "-i ${interface2}")];
+              ssh = {
+                enable = true;
+                authorizedKeys = [ "${readFile ./openssh.pub}" ];
+                port = 22;
+                hostRSAKey = ./dropbear.priv;
+              };
+            };
+            boot.initrd.preLVMCommands = ''
+              while true; do
+                if [ -f fnord ]; then
+                  poweroff
+                fi
+                sleep 1
+              done
+            '';
+          };
+
+        client =
+          { config, ... }:
+          {
+            environment.etc.knownHosts = {
+              text = concatStrings [
+                "server,"
+                "${toString (head (splitString " " (
+                  toString (elemAt (splitString "\n" config.networking.extraHosts) 2)
+                )))} "
+                "${readFile ./dropbear.pub}"
+              ];
+            };
+          };
       };
-  };
 
-  testScript = ''
-    startAll;
-    $client->waitForUnit("network.target");
-    $client->copyFileFromHost("${./openssh.priv}","/etc/sshKey");
-    $client->succeed("chmod 0600 /etc/sshKey");
-    $client->waitUntilSucceeds("ping -c 1 server");
-    $client->succeed("ssh -i /etc/sshKey -o UserKnownHostsFile=/etc/knownHosts server 'touch /fnord'");
-    $client->shutdown;
-  '';
-})
+      testScript = ''
+        $client->waitForUnit("network.target");
+        $client->copyFileFromHost("${./openssh.priv}","/etc/sshKey");
+        $client->succeed("chmod 0600 /etc/sshKey");
+        $server->start;
+        $client->waitUntilSucceeds("ping -c 1 server");
+        $client->succeed("ssh -i /etc/sshKey -o UserKnownHostsFile=/etc/knownHosts server 'touch /fnord'");
+        $client->shutdown;
+      '';
+    };
+  }) [false true] 
+)
