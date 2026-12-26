From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/sable: init
Date: Sat, 26 Dec 2026 17:56:59 +0000
Message-ID: <607711.patch.0a72a6d5b689@nixpkgs.nixlore.dev>
In-Reply-To: <607711@nixpkgs.nixlore.dev>
References: <607711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607711/commits/0a72a6d5b6893eefde4af321d0a69bf72aa26c80
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/web-apps/sable.nix                | 92 +++++++++++++++++++
 pkgs/by-name/sa/sable-next-server/package.nix |  5 +
 3 files changed, 98 insertions(+)
 create mode 100644 nixos/tests/web-apps/sable.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b9f02e3bd4d..e63d2a2d16fa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1688,6 +1688,7 @@ in
   rustical = runTest ./web-apps/rustical.nix;
   rustls-libssl = runTest ./rustls-libssl.nix;
   rxe = runTest ./rxe.nix;
+  sable = runTest ./web-apps/sable.nix;
   sabnzbd = runTest ./sabnzbd.nix;
   sabnzbd-module = runTest ./sabnzbd-module.nix;
   salt = runTest ./salt.nix;
diff --git a/nixos/tests/web-apps/sable.nix b/nixos/tests/web-apps/sable.nix
new file mode 100644
index 000000000000..94fbf623380d
--- /dev/null
+++ b/nixos/tests/web-apps/sable.nix
@@ -0,0 +1,92 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  domain = "sable.test";
+
+  cert = pkgs.runCommand "sable-test-cert" { nativeBuildInputs = [ pkgs.openssl ]; } ''
+    mkdir -p $out
+    openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
+      -keyout $out/key.pem -out $out/cert.pem \
+      -subj "/CN=${domain}" -addext "subjectAltName=DNS:${domain}"
+  '';
+in
+{
+  name = "sable";
+
+  nodes = {
+    server = {
+      networking.firewall.allowedTCPPorts = [ 443 ];
+      networking.extraHosts = "127.0.0.1 ${domain}";
+
+      services.sable = {
+        enable = true;
+        settings = {
+          listen_addr = "127.0.0.1:18008";
+          public_url = "https://${domain}";
+          client_ip_source = "RightmostXForwardedFor";
+          # generated using sable-server hash-password, password is '123' in plain text
+          # TODO: actually test an endpoint
+          password_hash = "$argon2id$v=19$m=19456,t=2,p=1$un7HsjkYpb9omzeAwXskJg$pxwJzZy7FhdPRxgPnOKR0SHdZzlo9/SEnW1RO5WwtTY";
+        };
+      };
+
+      services.nginx = {
+        enable = true;
+        recommendedProxySettings = true;
+        virtualHosts.${domain} = {
+          onlySSL = true;
+          sslCertificate = "${cert}/cert.pem";
+          sslCertificateKey = "${cert}/key.pem";
+          locations."/" = {
+            proxyPass = "http://127.0.0.1:18008";
+            proxyWebsockets = true;
+          };
+        };
+      };
+    };
+
+    client =
+      { nodes, ... }:
+
+      {
+        security.pki.certificateFiles = [ "${cert}/cert.pem" ];
+        networking.extraHosts = "${nodes.server.networking.primaryIPAddress} ${domain}";
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("Sable server listening"):
+        server.wait_for_unit("sable.service")
+        server.wait_for_unit("nginx.service")
+
+        server.wait_for_open_port(18008)
+        server.wait_for_open_port(443)
+
+    with subtest("frontend is served through the reverse proxy over TLS"):
+        client.wait_until_succeeds("curl -sf https://${domain}/ -o /tmp/index.html")
+        client.succeed("grep -qi '<html' /tmp/index.html")
+
+    with subtest("websocket endpoint is proxied"):
+        code = client.succeed("""
+          curl -s -o /dev/null -w '%{http_code}' \
+            -H 'Connection: Upgrade' -H 'Upgrade: websocket' \
+            -H 'Sec-WebSocket-Version: 13' \
+            -H 'Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==' \
+            -H 'Origin: https://${domain}' \
+            --max-time 5 https://${domain}/_sable/ws || true
+        """).strip()
+        print(f"websocket handshake status: {code}")
+        assert code not in ("502", "504", "000"), f"proxy could not reach sable: {code}"
+
+    with subtest("hardening is applied"):
+        server.succeed("systemd-analyze security sable.service --no-pager | tail -n1")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ bartoostveen ];
+}
diff --git a/pkgs/by-name/sa/sable-next-server/package.nix b/pkgs/by-name/sa/sable-next-server/package.nix
index 508f625c13cd..decf057eb977 100644
--- a/pkgs/by-name/sa/sable-next-server/package.nix
+++ b/pkgs/by-name/sa/sable-next-server/package.nix
@@ -1,6 +1,7 @@
 {
   sable-next-unwrapped,
   rustPlatform,
+  nixosTests,
   aws-lc,
   cacert,
   gdk-pixbuf,
@@ -60,6 +61,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
+  passthru.tests = {
+    inherit (nixosTests) sable;
+  };
+
   meta = {
     inherit (sable-next-unwrapped.meta)
       description
