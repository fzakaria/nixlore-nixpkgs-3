From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/snid: test that it proxies
Date: Thu, 09 Apr 2026 00:43:09 +0000
Message-ID: <508142.patch.664dddb64b0e@nixpkgs.nixlore.dev>
In-Reply-To: <508142@nixpkgs.nixlore.dev>
References: <508142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508142/commits/664dddb64b0e97b326fa3898315ea3ada0df8bd0
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/snid.nix | 71 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 62 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/snid.nix b/nixos/tests/snid.nix
index 7d87e6282130..11e8dd03cccc 100644
--- a/nixos/tests/snid.nix
+++ b/nixos/tests/snid.nix
@@ -1,30 +1,83 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
+let
+  domain = "backend.example.com";
+  port = 443;
+  certs =
+    pkgs.runCommand "snid-test-certs"
+      {
+        nativeBuildInputs = [ pkgs.openssl ];
+      }
+      ''
+        mkdir -p $out
+        openssl req -x509 \
+          -subj '/CN=${domain}/' \
+          -addext 'subjectAltName = DNS:${domain}' \
+          -keyout "$out/key.pem" \
+          -out "$out/cert.pem" -noenc
+      '';
+in
 {
   _class = "nixosTest";
   name = "snid";
 
   nodes = {
-    machine =
-      { pkgs, ... }:
+    # Serves a simple HTTPS page that we expect to receive via snid
+    backend =
+      { ... }:
+      {
+        services.nginx = {
+          enable = true;
+          virtualHosts.${domain} = {
+            onlySSL = true;
+            sslCertificate = "${certs}/cert.pem";
+            sslCertificateKey = "${certs}/key.pem";
+            root = pkgs.writeTextDir "index.html" "snid test OK";
+          };
+        };
+        networking.firewall.allowedTCPPorts = [ port ];
+      };
+
+    # Runs snid, proxying to the backend.
+    snid =
+      { nodes, pkgs, ... }:
+      let
+        backendIp = nodes.backend.networking.primaryIPv6Address;
+      in
       {
         system.services.snid = {
           imports = [ pkgs.snid.services.default ];
           snid = {
-            listen = [ "tcp:8443" ];
+            listen = [ "tcp:${toString port}" ];
             mode = "tcp";
-            backendCidrs = [ "127.0.0.0/8" ];
+            backendCidrs = [ "${backendIp}/128" ];
           };
         };
 
-        networking.firewall.allowedTCPPorts = [ 8443 ];
+        networking.hosts.${backendIp} = [ domain ];
+        networking.firewall.allowedTCPPorts = [ port ];
+      };
+
+    # Makes HTTPS requests to snid.
+    client =
+      { nodes, pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.curl ];
+        networking.hosts.${nodes.snid.networking.primaryIPAddress} = [ domain ];
       };
   };
 
   testScript = ''
     start_all()
-    machine.wait_for_unit("multi-user.target")
-    machine.wait_for_unit("snid.service")
-    machine.wait_for_open_port(8443)
+
+    backend.wait_for_unit("nginx.service")
+    backend.wait_for_open_port(${toString port})
+
+    snid.wait_for_unit("snid.service")
+    snid.wait_for_open_port(${toString port})
+
+    with subtest("snid proxies HTTPS connection based on SNI"):
+        result = client.succeed("curl -k -sf https://${domain}")
+        assert "snid test OK" in result, f"Unexpected response: {result!r}"
   '';
 
   meta.maintainers = with lib.maintainers; [ tomfitzhenry ];
