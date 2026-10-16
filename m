From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/test/bulwark: test plugin signature validity
Date: Fri, 16 Oct 2026 17:47:18 +0000
Message-ID: <574920.patch.0371cda14214@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/0371cda142141ac9914f26085591e549dfbff4ef
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174718.UKS6jey5EfEMJRZqbFCWNhIKkQbymlVCVAqD45DXND8@z>

---
 nixos/tests/bulwark.nix | 38 +++++++++++++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
index e78fa3203d04..513e31996fd4 100644
--- a/nixos/tests/bulwark.nix
+++ b/nixos/tests/bulwark.nix
@@ -1,4 +1,8 @@
 { pkgs, ... }:
+let
+  forwardedPort = 3000;
+  internalPort = 3000;
+in
 {
   name = "bulwark";
   meta = with pkgs.lib.maintainers; {
@@ -8,21 +12,49 @@
   };
 
   nodes.machine = {
+    virtualisation.forwardPorts = [
+      {
+        host.port = forwardedPort;
+        guest.port = internalPort;
+      }
+    ];
+    networking.firewall.allowedTCPPorts = [ internalPort ];
+
     services.bulwark = {
       enable = true;
+      port = internalPort;
       settings.allowCustomJmapEndpoint = true;
+      # Password "admin"
+      admin.passwordHashFile = pkgs.writeText "bulwark-admin" ''
+        $scrypt$N=16384,r=8,p=1$p+G5gy2J4oeH/2r1ej7mjJzCDVMdBp9oTQ2Jq0wuJfY=$NYYjzIGt31IUUhqWTE44nHVwhE/ycpqagBK9TY1CA+3ga7V0TFujUE2AbgwoTlZBjSxlFKRVqMT7jzb8lCMU/Q==
+      '';
+      plugins = with pkgs.bulwark-plugins; [
+        {
+          package = ai-assistant;
+        }
+      ];
     };
   };
 
+  extraPythonPackages = p: [
+    p.requests
+  ];
+
   testScript = ''
-    import json
+    import json, requests
 
     machine.wait_for_unit("bulwark")
-    machine.wait_for_open_port(3000)
+    machine.wait_for_open_port(${toString internalPort})
 
-    status = machine.succeed("curl -f http://localhost:3000/api/health")
+    status = machine.succeed("curl -f http://localhost:${toString internalPort}/api/health")
     assert json.loads(status)["status"] == "healthy", "The fetched config does not match"
 
+    with subtest("Verify plugin signatures"):
+      admin_session = requests.Session()
+      admin_session.post("http://localhost:${toString forwardedPort}/api/admin/auth", json = {"password": "admin"})
+      plugin_signing = admin_session.get("http://localhost:${toString forwardedPort}/api/admin/plugin-signing")
+      assert plugin_signing.json()["refused"] == [], "Some plugins are not signed correctly"
+
     machine.wait_until_succeeds("journalctl -u bulwark | grep -q 'scheduler not started'")
     machine.fail("journalctl -u bulwark | grep -q 'init skipped'")
   '';
