From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/tests/predictableInterfaceNames: test stateVersion 18.03 and 18.09
Date: Sun, 22 Apr 2018 09:26:55 +0000
Message-ID: <39329.patch.54e95b2574e8@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/54e95b2574e88c8b4e5a92f019c4db88de5e3b45
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/predictable-interface-names.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index 4b13d4072289..4497e42d7146 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -2,11 +2,12 @@
 
 let
   inherit (import ../lib/testing.nix { inherit system; }) makeTest pkgs;
-in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
+in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: stateV: {
   name = pkgs.lib.optionalString (!predictable) "un" + "predictable"
-       + pkgs.lib.optionalString withNetworkd "Networkd";
+       + pkgs.lib.optionalString withNetworkd "Networkd"
+       + builtins.replaceStrings ["."] [""] stateV;
   value = makeTest {
-    name = "${if predictable then "" else "un"}predictableInterfaceNames${if withNetworkd then "-with-networkd" else ""}";
+    name = "${if predictable then "" else "un"}predictableInterfaceNames${if withNetworkd then "-with-networkd" else ""}-${stateV}";
     meta = {};
 
     machine = { lib, ... }: {
@@ -15,9 +16,8 @@ in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
       networking.dhcpcd.enable = !withNetworkd;
       # So we can see the initrd device names in the log
       # although we don't add an automated test here
-      boot.initrd.network.enable = true;
-      # test new behavior for 18.09
-      system.stateVersion = "18.09";
+      boot.initrd.network.enable = (stateV == "18.09");
+      system.stateVersion = stateV;
     };
 
     testScript = ''
@@ -26,4 +26,4 @@ in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
       $machine->fail("ip link show ${if predictable then "eth0" else "ens3"}");
     '';
   };
-}) [[true false] [true false]])
+}) [[true false] [true false] ["18.03" "18.09"]])
