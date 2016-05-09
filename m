From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] refactor listen addresses helper to only hand our localhost address if explicitly asked to
Date: Mon, 09 May 2016 09:04:00 +0000
Message-ID: <15315.patch.08ee155fdf36@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/08ee155fdf36f74116e88cd46172bdfab9214ed7
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/lib/network.nix    | 22 ++++++++++---------
 nixos/modules/flyingcircus/roles/mongodb.nix  |  4 +++-
 .../modules/flyingcircus/roles/postgresql.nix |  4 +++-
 3 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/flyingcircus/lib/network.nix b/nixos/modules/flyingcircus/lib/network.nix
index 29be070e54b8..1e9559b09ddd 100644
--- a/nixos/modules/flyingcircus/lib/network.nix
+++ b/nixos/modules/flyingcircus/lib/network.nix
@@ -17,14 +17,16 @@
     builtins.length (lib.splitString ":" address_or_network) > 1;
 
   listenAddresses = config: interface:
-  [ "127.0.0.1" "::1" ] ++ (
-    if builtins.hasAttr interface config.networking.interfaces
-    then
-      let
-        interface_config = builtins.getAttr interface config.networking.interfaces;
-      in
-        (map (addr: addr.address) interface_config.ip4) ++
-        (map (addr: addr.address) interface_config.ip6)
-    else []);
-
+    if interface == "lo"
+    # lo isn't part of the enc. Hard code it here.
+    then [ "127.0.0.1" "::1" ]
+    else
+      if builtins.hasAttr interface config.networking.interfaces
+      then
+        let
+          interface_config = builtins.getAttr interface config.networking.interfaces;
+        in
+          (map (addr: addr.address) interface_config.ip4) ++
+          (map (addr: addr.address) interface_config.ip6)
+      else [];
 }
diff --git a/nixos/modules/flyingcircus/roles/mongodb.nix b/nixos/modules/flyingcircus/roles/mongodb.nix
index 1420b41689a3..8bb39d5ce5a7 100644
--- a/nixos/modules/flyingcircus/roles/mongodb.nix
+++ b/nixos/modules/flyingcircus/roles/mongodb.nix
@@ -4,7 +4,9 @@ let
   cfg = config.flyingcircus;
   fclib = import ../lib;
 
-  listen_addresses = fclib.listenAddresses config "ethsrv";
+  listen_addresses =
+    fclib.listenAddresses config "lo" ++
+    fclib.listenAddresses config "ethsrv";
 
   local_config_path = /etc/local/mongodb/mongodb.conf;
 
diff --git a/nixos/modules/flyingcircus/roles/postgresql.nix b/nixos/modules/flyingcircus/roles/postgresql.nix
index a85cfe41d4c2..00129a0c7869 100644
--- a/nixos/modules/flyingcircus/roles/postgresql.nix
+++ b/nixos/modules/flyingcircus/roles/postgresql.nix
@@ -60,7 +60,9 @@ let
       (min [64 (shared_buffers / 32)])
       1];
 
-  listen_addresses = fclib.listenAddresses config "ethsrv";
+  listen_addresses =
+    fclib.listenAddresses config "lo" ++
+    fclib.listenAddresses config "ethsrv";
 
   # I hate you nix. /a/path in nix is obviously different from the string
   # "/a/path". Like the former puts the path into the store. But how do I get
