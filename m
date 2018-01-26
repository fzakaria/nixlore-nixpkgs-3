From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add nixos/tests/predictable-interface-names to release-small.nix
Date: Fri, 26 Jan 2018 20:09:45 +0000
Message-ID: <34305.patch.55fd41ba0d57@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305/commits/55fd41ba0d57fd590a8bd9625317ae170fc5b967
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix                               |  8 ++++++--
 nixos/release-small.nix                     |  1 +
 nixos/release.nix                           |  1 +
 nixos/tests/predictable-interface-names.nix | 11 +++++++++--
 4 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 8f67c6bb0ca3..f2e6bacdc98b 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -440,8 +440,12 @@ rec {
   init = list: assert list != []; take (length list - 1) list;
 
 
-  /* FIXME(zimbatm) Not used anywhere
-   */
+  /* return the image of the cross product of some lists by a function
+
+    Example:
+      crossLists (x:y: "${toString x}${toString y}") [[1 2] [3 4]]
+      => [ "13" "14" "23" "24" ]
+  */
   crossLists = f: foldl (fs: args: concatMap (f: map f args) fs) [f];
 
 
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index e9f3cfb4de53..52a2d6e24fb7 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -41,6 +41,7 @@ in rec {
         nfs3
         openssh
         php-pcre
+        predictable-interface-names
         proxy
         simple;
       installer = {
diff --git a/nixos/release.nix b/nixos/release.nix
index 846d87b18d6a..ad1484223096 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -325,6 +325,7 @@ in rec {
   tests.pgmanage = callTest tests/pgmanage.nix {};
   tests.postgis = callTest tests/postgis.nix {};
   #tests.pgjwt = callTest tests/pgjwt.nix {};
+  tests.predictable-interface-names = callSubTests tests/predictable-interface-names.nix {};
   tests.printing = callTest tests/printing.nix {};
   tests.prometheus = callTest tests/prometheus.nix {};
   tests.proxy = callTest tests/proxy.nix {};
diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index d89e73238209..c117f9da9140 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -1,9 +1,12 @@
-{ system ? builtins.currentSystem }:
+{ system ? builtins.currentSystem
+, pkgs ? import ../.. { inherit system; }
+}:
 with import ../lib/testing.nix { inherit system; };
 let boolToString = x: if x then "yes" else "no"; in
 let testWhenSetTo = predictable: withNetworkd:
 makeTest {
   name = "predictableInterfaceNames-${boolToString predictable}-with-networkd-${boolToString withNetworkd}";
+  meta = {};
 
   machine = { config, pkgs, ... }: {
     networking.usePredictableInterfaceNames = pkgs.stdenv.lib.mkForce predictable;
@@ -17,4 +20,8 @@ makeTest {
     $machine->fail("ip link show ${if predictable then "eth0" else "ens3"}");
   '';
 }; in
-map (f: map f [true false]) (map testWhenSetTo [ true false ])
+with pkgs.stdenv.lib.lists;
+with pkgs.stdenv.lib.attrsets;
+listToAttrs (map (drv: nameValuePair drv.name drv) (
+crossLists testWhenSetTo [[true false] [true false]]
+))
