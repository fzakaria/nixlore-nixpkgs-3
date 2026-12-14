From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/geoclue2: test the ip source
Date: Mon, 14 Dec 2026 17:40:02 +0000
Message-ID: <602405.patch.0108f206efc1@nixpkgs.nixlore.dev>
In-Reply-To: <602405@nixpkgs.nixlore.dev>
References: <602405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602405/commits/0108f206efc1b5439728968381e6e940f602a3c9
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/geoclue2.nix | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/geoclue2.nix b/nixos/tests/geoclue2.nix
index 0b836c5699c2..712f381ef96b 100644
--- a/nixos/tests/geoclue2.nix
+++ b/nixos/tests/geoclue2.nix
@@ -5,7 +5,7 @@
     maintainers = with lib.maintainers; [ rhendric ];
   };
 
-  nodes.machine = {
+  nodes.static = {
     imports = [ common/user-account.nix ];
 
     location = {
@@ -22,15 +22,39 @@
     };
   };
 
+  nodes.ip = {
+    imports = [ common/user-account.nix ];
+
+    services.geoclue2 = {
+      enable = true;
+      enableDemoAgent = true;
+      # The IP source sends its Ichnaea query to this URL too.
+      geoProviderUrl = "http://localhost/v1/geolocate";
+    };
+
+    services.nginx = {
+      enable = true;
+      virtualHosts.localhost.locations."/v1/geolocate".return =
+        "200 '{\"location\": {\"lat\": 12.345, \"lng\": -67.89}, \"accuracy\": 1000}'";
+    };
+  };
+
   testScript =
     let
       inherit (config.node) pkgs;
     in
     ''
-      whereAmI = machine.succeed('machinectl shell alice@.host ${pkgs.geoclue2}/libexec/geoclue-2.0/demos/where-am-i -t 5')
+      start_all()
+
+      whereAmI = static.succeed('machinectl shell alice@.host ${pkgs.geoclue2}/libexec/geoclue-2.0/demos/where-am-i -t 5')
       assert ("Latitude:    12.345000°" in whereAmI), f"Incorrect latitude in:\n{whereAmI}"
       assert ("Longitude:   -67.890000°" in whereAmI), f"Incorrect longitude in:\n{whereAmI}"
       assert ("Altitude:    123.450000 meters" in whereAmI), f"Incorrect altitude in:\n{whereAmI}"
       assert ("Accuracy:    1000 meters" in whereAmI), f"Incorrect accuracy in:\n{whereAmI}"
+
+      ip.wait_for_unit("nginx.service")
+      whereAmI = ip.succeed('machinectl shell alice@.host ${pkgs.geoclue2}/libexec/geoclue-2.0/demos/where-am-i -t 15')
+      assert ("Latitude:    12.345000°" in whereAmI), f"Incorrect latitude in:\n{whereAmI}"
+      assert ("Longitude:   -67.890000°" in whereAmI), f"Incorrect longitude in:\n{whereAmI}"
     '';
 }
