From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/coturn-modular: init
Date: Wed, 02 Dec 2026 14:07:19 +0000
Message-ID: <596613.patch.d218997cf4cb@nixpkgs.nixlore.dev>
In-Reply-To: <596613@nixpkgs.nixlore.dev>
References: <596613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596613/commits/d218997cf4cb08f7d8ab2845e18dc90facf57cc1
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/coturn-modular.nix     | 97 ++++++++++++++++++++++++++++++
 pkgs/by-name/co/coturn/package.nix |  4 +-
 3 files changed, 101 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/coturn-modular.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..f17acf895456 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -524,6 +524,7 @@ in
     _module.args.enableXWayland = false;
   };
   coturn = runTest ./coturn.nix;
+  coturn-modular = runTest ./coturn-modular.nix;
   couchdb = runTest ./couchdb.nix;
   credentials-fwcfg = runTest {
     imports = [ ./credentials.nix ];
diff --git a/nixos/tests/coturn-modular.nix b/nixos/tests/coturn-modular.nix
new file mode 100644
index 000000000000..d3fbacd74015
--- /dev/null
+++ b/nixos/tests/coturn-modular.nix
@@ -0,0 +1,97 @@
+{ pkgs, lib, ... }:
+{
+  _class = "nixosTest";
+  name = "coturn-modular";
+
+  nodes = {
+    default =
+      { pkgs, ... }:
+      {
+        system.services.coturn = {
+          imports = [ pkgs.coturn.services.default ];
+        };
+      };
+
+    secrets =
+      { pkgs, config, ... }:
+      let
+        ip = config.networking.primaryIPAddress;
+      in
+      {
+        boot.postBootCommands = ''
+          echo "some-very-secret-string" > /run/coturn-secret
+          ${pkgs.openssl}/bin/openssl req -x509 -newkey rsa:2048 -nodes \
+            -keyout /run/coturn-key.pem -out /run/coturn-cert.pem \
+            -days 1 -subj "/CN=${ip}" \
+            -addext "subjectAltName=IP:${ip},IP:127.0.0.1"
+          chmod 0600 /run/coturn-secret /run/coturn-key.pem
+          chmod 0644 /run/coturn-cert.pem
+        '';
+
+        system.services.coturn-auth = {
+          imports = [ pkgs.coturn.services.default ];
+          coturn = {
+            staticAuthSecretFile = "/run/coturn-secret";
+            certFile = "/run/coturn-cert.pem";
+            pkeyFile = "/run/coturn-key.pem";
+            settings = {
+              realm = "example.com";
+              use-auth-secret = true;
+              fingerprint = true;
+            };
+          };
+        };
+
+        system.services.coturn-lowport = {
+          imports = [ pkgs.coturn.services.default ];
+          coturn.settings = {
+            listening-port = 443;
+            tls-listening-port = 5443;
+            listening-ip = [ "127.0.0.1" ];
+            no-auth = true;
+          };
+        };
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      uclient = lib.getExe' pkgs.coturn "turnutils_uclient";
+      ip = nodes.secrets.networking.primaryIPAddress;
+    in
+    ''
+      start_all()
+
+      with subtest("by default works without configuration"):
+          default.wait_for_unit("coturn.service")
+          default.wait_for_open_port(3478)
+
+      with subtest("works with staticAuthSecretFile, certFile, pkeyFile and multiple instances"):
+          secrets.wait_for_unit("coturn-auth.service")
+          secrets.wait_for_unit("coturn-lowport.service")
+          secrets.wait_for_open_port(3478)
+          secrets.wait_for_open_port(5349)
+          secrets.wait_for_open_port(443, "127.0.0.1")
+
+          # The /etc config ends with an empty secret key and never contains the secret
+          secrets.succeed("tail -n 1 /etc/system-services/coturn-auth/turnserver.conf | grep -qx 'static-auth-secret='")
+          secrets.fail("grep 'some-very-secret-string' /etc/system-services/coturn-auth/turnserver.conf")
+          # The runtime config is private and has the secret appended to that line
+          secrets.succeed("test $(stat -c %a /run/coturn-coturn-auth/turnserver.cfg) = 600")
+          secrets.succeed("grep -qx 'static-auth-secret=some-very-secret-string' /run/coturn-coturn-auth/turnserver.cfg")
+
+          # Loopback peers are forbidden by default
+          out = secrets.fail("${uclient} -W some-very-secret-string 127.0.0.1 -DgX -e 127.0.0.1 -n 1 -c -y 2>&1")
+          assert "error 403" in out, out
+          # Allowed peer IP over UDP succeeds
+          secrets.succeed("${uclient} -W some-very-secret-string ${ip} -DgX -e ${ip} -n 1 -c -y")
+          # Allowed peer IP over TLS (using root-owned certFile/pkeyFile via LoadCredential) succeeds
+          secrets.succeed("${uclient} -t -S -p 5349 -E /run/coturn-cert.pem -W some-very-secret-string ${ip} -DgX -e ${ip} -n 1 -c -y")
+
+      with subtest("systemd hardening report"):
+          default.log(default.execute("systemd-analyze security coturn.service | grep -v '✓'")[1])
+    '';
+
+  meta.maintainers = with lib.maintainers; [ moraxyc ];
+}
diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index 4f0494538c32..a3b34694c935 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -55,7 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-fcommon";
 
   passthru = {
-    tests.coturn = nixosTests.coturn;
+    tests = {
+      inherit (nixosTests) coturn coturn-modular;
+    };
     services.default = {
       imports = [
         (lib.modules.importApply ./service.nix {
