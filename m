From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/step-ca: migrate to systemd-nspawn containers
Date: Wed, 23 Dec 2026 11:39:47 +0000
Message-ID: <606373.patch.a8bfa217871e@nixpkgs.nixlore.dev>
In-Reply-To: <606373@nixpkgs.nixlore.dev>
References: <606373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606373/commits/a8bfa217871e1c9866e74ce8aadc09c5ee097b84
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/step-ca/acme.nix | 102 +++++++++++++++++------------------
 1 file changed, 50 insertions(+), 52 deletions(-)

diff --git a/nixos/tests/step-ca/acme.nix b/nixos/tests/step-ca/acme.nix
index 12727a304d9c..58425a5a99ea 100644
--- a/nixos/tests/step-ca/acme.nix
+++ b/nixos/tests/step-ca/acme.nix
@@ -4,9 +4,9 @@ let
 in
 {
   name = "step-ca";
-  nodes = {
+  containers = {
     caserver =
-      { config, pkgs, ... }:
+      { config, ... }:
       {
         environment.etc.password-file.source = snakeoilCerts.intermediate.password;
         services.step-ca = {
@@ -36,73 +36,71 @@ in
         };
       };
 
-    caclient =
-      { config, pkgs, ... }:
-      {
-        security.acme.defaults.server = "https://caserver:8443/acme/acme/directory";
-        security.acme.defaults.email = "root@example.org";
-        security.acme.acceptTerms = true;
+    caclient = {
+      security.acme.defaults.server = "https://caserver:8443/acme/acme/directory";
+      security.acme.defaults.email = "root@example.org";
+      security.acme.acceptTerms = true;
 
-        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
+      security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
 
-        networking.firewall.allowedTCPPorts = [
-          80
-          443
-        ];
+      networking.firewall.allowedTCPPorts = [
+        80
+        443
+      ];
 
-        services.nginx = {
-          enable = true;
-          virtualHosts = {
-            "caclient" = {
-              forceSSL = true;
-              enableACME = true;
-            };
+      services.nginx = {
+        enable = true;
+        virtualHosts = {
+          "caclient" = {
+            forceSSL = true;
+            enableACME = true;
           };
         };
       };
+    };
 
-    caclientcaddy =
-      { config, pkgs, ... }:
-      {
-        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
+    caclientcaddy = {
+      security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
 
-        networking.firewall.allowedTCPPorts = [
-          80
-          443
-        ];
+      networking.firewall.allowedTCPPorts = [
+        80
+        443
+      ];
 
-        services.caddy = {
-          enable = true;
-          virtualHosts."caclientcaddy".extraConfig = ''
-            respond "Welcome to Caddy!"
+      services.caddy = {
+        enable = true;
+        virtualHosts."caclientcaddy".extraConfig = ''
+          respond "Welcome to Caddy!"
 
-            tls caddy@example.org {
-              ca https://caserver:8443/acme/acme/directory
-            }
-          '';
-        };
+          tls caddy@example.org {
+            ca https://caserver:8443/acme/acme/directory
+          }
+        '';
       };
+    };
 
-    catester =
-      { config, pkgs, ... }:
-      {
-        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
-      };
+    catester = {
+      security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
+    };
   };
 
   testScript = # python
     ''
-      catester.start()
-      caserver.wait_for_unit("step-ca.service")
-      caserver.wait_until_succeeds("journalctl -o cat -u step-ca.service | grep '${pkgs.step-ca.version}'")
+      with subtest("step-ca starts up successfully"):
+          caserver.wait_for_unit("step-ca.service")
+          caserver.wait_until_succeeds("journalctl -o cat -u step-ca.service | grep '${pkgs.step-ca.version}'")
+
+      start_all()
 
-      caclient.wait_for_unit("acme-caclient.service")
-      # The order is run asynchonously, keep trying.
-      catester.wait_until_succeeds("curl https://caclient/ | grep \"Welcome to nginx!\"")
+      with subtest("caclient successfully acquires certificate via ACME"):
+          caclient.wait_for_unit("acme-caclient.service")
+          caclient.wait_for_unit("nginx.service")
+          catester.wait_until_succeeds("curl https://caclient/ | grep \"Welcome to nginx!\"")
 
-      caclientcaddy.wait_for_unit("caddy.service")
-      # It’s hard to know when Caddy has finished the ACME dance with
-      # step-ca, so we keep trying cURL until success.
-      catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
+      with subtest("caddy successfully acquires certificate via ACME"):
+          caclientcaddy.wait_for_unit("caddy.service")
+          # It’s hard to know when Caddy has finished the ACME dance with
+          # step-ca, so we keep trying cURL until success.
+          catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
     '';
 }
