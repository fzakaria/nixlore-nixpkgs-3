From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] extract listenAddress to fclib
Date: Mon, 09 May 2016 09:37:13 +0000
Message-ID: <15317.patch.e76bc609f3de@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/e76bc609f3de71551a37449142a2d3142999441a
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/lib/network.nix      | 12 ++++++++++++
 nixos/modules/flyingcircus/roles/postgresql.nix | 11 ++---------
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/flyingcircus/lib/network.nix b/nixos/modules/flyingcircus/lib/network.nix
index 124dbb5cd147..29be070e54b8 100644
--- a/nixos/modules/flyingcircus/lib/network.nix
+++ b/nixos/modules/flyingcircus/lib/network.nix
@@ -15,4 +15,16 @@
 
   isIp6 = address_or_network:
     builtins.length (lib.splitString ":" address_or_network) > 1;
+
+  listenAddresses = config: interface:
+  [ "127.0.0.1" "::1" ] ++ (
+    if builtins.hasAttr interface config.networking.interfaces
+    then
+      let
+        interface_config = builtins.getAttr interface config.networking.interfaces;
+      in
+        (map (addr: addr.address) interface_config.ip4) ++
+        (map (addr: addr.address) interface_config.ip6)
+    else []);
+
 }
diff --git a/nixos/modules/flyingcircus/roles/postgresql.nix b/nixos/modules/flyingcircus/roles/postgresql.nix
index b090f40842b9..a85cfe41d4c2 100644
--- a/nixos/modules/flyingcircus/roles/postgresql.nix
+++ b/nixos/modules/flyingcircus/roles/postgresql.nix
@@ -2,6 +2,7 @@
 
 let
   cfg = config.flyingcircus;
+  fclib = import ../lib;
 
   # This looks clunky.
   version =
@@ -59,15 +60,7 @@ let
       (min [64 (shared_buffers / 32)])
       1];
 
-  listen_addresses = [ "127.0.0.1" "::1" ] ++ (
-    if builtins.hasAttr "ethsrv" config.networking.interfaces
-    then
-      let
-        ethsrv = config.networking.interfaces.ethsrv;
-      in
-        (map (addr: addr.address) ethsrv.ip4) ++
-        (map (addr: addr.address) ethsrv.ip6)
-    else []);
+  listen_addresses = fclib.listenAddresses config "ethsrv";
 
   # I hate you nix. /a/path in nix is obviously different from the string
   # "/a/path". Like the former puts the path into the store. But how do I get
