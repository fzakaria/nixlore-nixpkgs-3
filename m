From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containers: No device wait for ip address + test
Date: Sun, 13 Sep 2015 11:02:06 +0000
Message-ID: <9836.patch.9f94a5417c45@nixpkgs.nixlore.dev>
In-Reply-To: <9836@nixpkgs.nixlore.dev>
References: <9836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9836/commits/9f94a5417c453889667c533fa0006a8dff400b80
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting network.interfaces.<name>.ip4 fails due to missing udev
events for non-hardware interfaces. Thus container boot fails.

This patch removes the binding for containers.
---
 nixos/modules/tasks/network-interfaces-scripted.nix |  2 +-
 nixos/modules/tasks/network-interfaces.nix          |  2 +-
 nixos/tests/containers.nix                          | 11 +++++++++++
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 328d94cbb05c..b0cbd85d2c1c 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -110,7 +110,7 @@ in
           { description = "Address configuration of ${i.name}";
             wantedBy = [ "network-interfaces.target" ];
             before = [ "network-interfaces.target" ];
-            bindsTo = [ (subsystemDevice i.name) ];
+            bindsTo = if config.boot.isContainer then [] else [ (subsystemDevice i.name) ];
             after = [ (subsystemDevice i.name) "network-pre.target" ];
             serviceConfig.Type = "oneshot";
             serviceConfig.RemainAfterExit = true;
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a967fc77e686..db86b1ca6ca8 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -745,7 +745,7 @@ in
       { description = "Link configuration of ${i.name}";
         wantedBy = [ "network-interfaces.target" ];
         before = [ "network-interfaces.target" ];
-        bindsTo = [ (subsystemDevice i.name) ];
+        bindsTo = if config.boot.isContainer then [] else [ (subsystemDevice i.name) ];
         after = [ (subsystemDevice i.name) "network-pre.target" ];
         path = [ pkgs.iproute ];
         serviceConfig = {
diff --git a/nixos/tests/containers.nix b/nixos/tests/containers.nix
index ce36a7e0588f..d4825d8dcfdc 100644
--- a/nixos/tests/containers.nix
+++ b/nixos/tests/containers.nix
@@ -23,12 +23,23 @@ import ./make-test.nix ({ pkgs, ...} : {
               networking.firewall.allowPing = true;
             };
         };
+      containers.router =
+        { interfaces = [ "roeth" ];
+          config =
+            { networking.interfaces.roeth.ipAddress = "10.100.0.1";
+            };
+        };
 
       virtualisation.pathsInNixDB = [ pkgs.stdenv ];
     };
 
   testScript =
     ''
+      $machine->succeed("nixos-container list") =~ /router/ or die;
+
+      $machine->succeed("ip link add veth0 type veth peer name roeth");
+      $machine->succeed("nixos-container start router");
+
       $machine->succeed("nixos-container list") =~ /webserver/ or die;
 
       # Start the webserver container.
