From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/esel: add test
Date: Thu, 31 Dec 2026 12:10:00 +0000
Message-ID: <609801.patch.c5148727437e@nixpkgs.nixlore.dev>
In-Reply-To: <609801@nixpkgs.nixlore.dev>
References: <609801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609801/commits/c5148727437e016a629afade072cef0810e9dfd8
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |   1 +
 nixos/tests/web-apps/esel.nix    | 117 +++++++++++++++++++++++++++++++
 pkgs/by-name/es/esel/package.nix |   5 ++
 3 files changed, 123 insertions(+)
 create mode 100644 nixos/tests/web-apps/esel.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..457a55fa3a33 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -633,6 +633,7 @@ in
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
   ersatztv = runTest ./ersatztv.nix;
+  esel = runTest ./web-apps/esel.nix;
   espanso = import ./espanso.nix {
     inherit lib runTest;
   };
diff --git a/nixos/tests/web-apps/esel.nix b/nixos/tests/web-apps/esel.nix
new file mode 100644
index 000000000000..e48fb3a214d6
--- /dev/null
+++ b/nixos/tests/web-apps/esel.nix
@@ -0,0 +1,117 @@
+{ ... }:
+{
+  name = "esel";
+
+  node.pkgsReadOnly = false;
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      issuer = "http://127.0.0.1:8080/realms/eselac";
+
+      # The application performs OIDC discovery against Keycloak at startup.
+      fakeKeycloak = pkgs.writeText "fake-keycloak.py" ''
+        import json
+        from http.server import BaseHTTPRequestHandler, HTTPServer
+
+        metadata = {
+            "issuer": "${issuer}",
+            "authorization_endpoint": "${issuer}/protocol/openid-connect/auth",
+            "token_endpoint": "${issuer}/protocol/openid-connect/token",
+            "jwks_uri": "${issuer}/protocol/openid-connect/certs",
+            "userinfo_endpoint": "${issuer}/protocol/openid-connect/userinfo",
+            "end_session_endpoint": "${issuer}/protocol/openid-connect/logout",
+            "response_types_supported": ["code"],
+            "subject_types_supported": ["public"],
+            "id_token_signing_alg_values_supported": ["RS256"],
+        }
+
+        class Handler(BaseHTTPRequestHandler):
+            def do_GET(self):
+                if self.path == "/realms/eselac/.well-known/openid-configuration":
+                    body = json.dumps(metadata).encode()
+                    self.send_response(200)
+                    self.send_header("Content-Type", "application/json")
+                    self.send_header("Content-Length", str(len(body)))
+                    self.end_headers()
+                    self.wfile.write(body)
+                else:
+                    self.send_response(404)
+                    self.end_headers()
+
+        HTTPServer(("127.0.0.1", 8080), Handler).serve_forever()
+      '';
+    in
+    {
+      nixpkgs.config.allowUnfree = true;
+      virtualisation.memorySize = 2048;
+
+      systemd.services.fake-keycloak = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${pkgs.python3}/bin/python3 ${fakeKeycloak}";
+          Restart = "on-failure";
+        };
+      };
+
+      services.esel = {
+        enable = true;
+        keycloakUrl = "http://127.0.0.1:8080";
+        environment = {
+          SESSION_SECRET = "test-session-secret";
+          KEYCLOAK_CLIENT_SECRET = "test-client-secret";
+          KEYCLOAK_SERVICE_CLIENT_SECRET = "test-service-client-secret";
+          ESEL_WEBHOOK_SECRET = "test-webhook-secret";
+          ESEL_TELEGRAM_WEBHOOK_SECRET = "test-telegram-webhook-secret";
+        };
+      };
+
+      systemd.services.esel.after = [ "fake-keycloak.service" ];
+      systemd.services.esel.wants = [ "fake-keycloak.service" ];
+      systemd.services.esel.serviceConfig.ExecStartPre = pkgs.writeShellScript "wait-for-keycloak" ''
+        for _ in $(seq 1 100); do
+          ${pkgs.curl}/bin/curl --fail --silent "${issuer}/.well-known/openid-configuration" >/dev/null && exit 0
+          sleep 0.1
+        done
+        exit 1
+      '';
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("postgresql.target")
+    machine.wait_for_unit("esel-migrate.service")
+    machine.wait_for_unit("esel.service")
+    machine.wait_for_open_port(3000)
+
+    with subtest("database extensions and migrations"):
+        extensions = machine.succeed(
+            "sudo -u postgres psql -d esel -tAc \"SELECT extname FROM pg_extension\""
+        )
+        for ext in ("postgis", "timescaledb", "pg_trgm", "btree_gist"):
+            assert ext in extensions, f"Missing extension {ext}: {extensions}"
+
+        migrations = int(machine.succeed(
+            "sudo -u postgres psql -d esel -tAc \"SELECT count(*) FROM drizzle.__drizzle_migrations\""
+        ).strip())
+        assert migrations > 0, "Expected applied migrations"
+
+        hypertables = machine.succeed(
+            "sudo -u postgres psql -d esel -tAc \"SELECT hypertable_name FROM timescaledb_information.hypertables\""
+        )
+        assert "location" in hypertables, f"Expected location hypertable: {hypertables}"
+
+    with subtest("health endpoint"):
+        machine.wait_until_succeeds(
+            "curl --fail --silent http://127.0.0.1:3000/health | grep -qx OK"
+        )
+
+    with subtest("GBFS feed"):
+        gbfs = json.loads(machine.succeed(
+            "curl --fail --silent http://127.0.0.1:3000/gbfs/gbfs.json"
+        ))
+        assert gbfs["version"] == "3.2-RC", gbfs
+        assert gbfs["data"]["feeds"], gbfs
+  '';
+}
diff --git a/pkgs/by-name/es/esel/package.nix b/pkgs/by-name/es/esel/package.nix
index 59b1060d1660..95ff5cf3f856 100644
--- a/pkgs/by-name/es/esel/package.nix
+++ b/pkgs/by-name/es/esel/package.nix
@@ -12,6 +12,7 @@
   pnpmConfigHook,
   makeWrapper,
   vips,
+  nixosTests,
 }:
 
 let
@@ -125,6 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    tests.nixos = nixosTests.esel;
+  };
+
   meta = {
     description = "Bike-rental platform for esel.ac";
     homepage = "https://esel.ac";
