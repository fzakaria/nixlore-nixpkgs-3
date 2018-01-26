From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/predictables-interface-names: test the influence of networkd
Date: Fri, 26 Jan 2018 20:09:44 +0000
Message-ID: <34305.patch.ab928286d9cf@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305/commits/ab928286d9cf5ba4c8df65ba3681cd62d82b16bd
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/predictable-interface-names.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index ba92f7fa835d..d89e73238209 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -1,16 +1,20 @@
 { system ? builtins.currentSystem }:
 with import ../lib/testing.nix { inherit system; };
-let testWhenSetTo = status:
+let boolToString = x: if x then "yes" else "no"; in
+let testWhenSetTo = predictable: withNetworkd:
 makeTest {
-  name = "predictableInterfaceNames-${if status then "true" else "false"}";
+  name = "predictableInterfaceNames-${boolToString predictable}-with-networkd-${boolToString withNetworkd}";
 
   machine = { config, pkgs, ... }: {
-    networking.usePredictableInterfaceNames = pkgs.stdenv.lib.mkForce status;
+    networking.usePredictableInterfaceNames = pkgs.stdenv.lib.mkForce predictable;
+    networking.useNetworkd = withNetworkd;
+    networking.dhcpcd.enable = !withNetworkd;
   };
 
   testScript = ''
-    print $machine->succeed("ip link show ${if status then "ens3" else "eth0"}");
-    print $machine->fail("ip link show ${if status then "eth0" else "ens3"}");
+    print $machine->succeed("ip link");
+    $machine->succeed("ip link show ${if predictable then "ens3" else "eth0"}");
+    $machine->fail("ip link show ${if predictable then "eth0" else "ens3"}");
   '';
 }; in
-map testWhenSetTo [ true false ]
+map (f: map f [true false]) (map testWhenSetTo [ true false ])
