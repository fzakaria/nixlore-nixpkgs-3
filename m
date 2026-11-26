From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos/powerdns-admin: fix module & test for 2026.11.1
Date: Thu, 26 Nov 2026 14:41:12 +0000
Message-ID: <593662.patch.64b96be7c303@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/64b96be7c303c4c1a906b03cb58050fce1dd7feb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144112.4CaT35tqW6ePjF6HSPAVAZmvA7Uz3ZHOVFi5tN-r_uk@z>

---
 .../services/web-apps/powerdns-admin.nix      | 23 ++++++++++++-------
 nixos/tests/powerdns-admin.nix                | 19 +++++++++++++--
 2 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/powerdns-admin.nix b/nixos/modules/services/web-apps/powerdns-admin.nix
index 4247dca696f9..ef498001983f 100644
--- a/nixos/modules/services/web-apps/powerdns-admin.nix
+++ b/nixos/modules/services/web-apps/powerdns-admin.nix
@@ -15,11 +15,11 @@ let
   ''
   + optionalString (cfg.secretKeyFile != null) ''
     with open('${cfg.secretKeyFile}') as file:
-      SECRET_KEY = file.read()
+      SECRET_KEY = file.read().strip()
   ''
   + optionalString (cfg.saltFile != null) ''
     with open('${cfg.saltFile}') as file:
-      SALT = file.read()
+      SALT = file.read().strip()
   '';
 in
 {
@@ -63,8 +63,9 @@ in
       type = types.nullOr types.path;
       example = "/etc/powerdns-admin/secret";
       description = ''
-        The secret used to create cookies.
-        This needs to be set, otherwise the default is used and everyone can forge valid login cookies.
+        The secret used to sign cookies and email-confirmation links.
+        It must be at least 32 characters long, otherwise PowerDNS-Admin refuses
+        to start. Generate one with e.g. `openssl rand -hex 32`.
         Set this to null to ignore this setting and configure it through another way.
       '';
     };
@@ -73,8 +74,10 @@ in
       type = types.nullOr types.path;
       example = "/etc/powerdns-admin/salt";
       description = ''
-        The salt used for serialization.
-        This should be set, otherwise the default is used.
+        The bcrypt salt used to hash API keys, in the `$2b$12$` plus 22
+        characters form. It must be valid, otherwise PowerDNS-Admin refuses to
+        start. Generate one with
+        `nix-shell -p 'python3.withPackages (p: [ p.bcrypt ])' --run "python3 -c 'import bcrypt; print(bcrypt.gensalt().decode())'"`.
         Set this to null to ignore this setting and configure it through another way.
       '';
     };
@@ -88,10 +91,14 @@ in
 
       environment.FLASK_CONF = builtins.toFile "powerdns-admin-config.py" configText;
       environment.PYTHONPATH = pkgs.powerdns-admin.pythonPath;
+      environment.POWERDNSADMIN_ASSETS_PREBUILT = "1";
       serviceConfig = {
         ExecStart = "${pkgs.powerdns-admin}/bin/powerdns-admin --pid /run/powerdns-admin/pid ${escapeShellArgs cfg.extraArgs}";
-        # Set environment variables only for starting flask database upgrade
-        ExecStartPre = "${pkgs.coreutils}/bin/env FLASK_APP=${pkgs.powerdns-admin}/share/powerdnsadmin/__init__.py ${pkgs.python3Packages.flask}/bin/flask db upgrade -d ${pkgs.powerdns-admin}/share/migrations";
+        ExecStartPre = [
+          "${pkgs.coreutils}/bin/env FLASK_APP=${pkgs.powerdns-admin}/share/powerdnsadmin/__init__.py ${pkgs.python3Packages.flask}/bin/flask db upgrade -d ${pkgs.powerdns-admin}/share/migrations"
+          # Fails when the table the last migration creates is missing.
+          "${pkgs.coreutils}/bin/env FLASK_APP=${pkgs.powerdns-admin}/share/powerdnsadmin/__init__.py ${pkgs.python3Packages.flask}/bin/flask check-auth-throttle"
+        ];
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStop = "${pkgs.coreutils}/bin/kill -TERM $MAINPID";
         PIDFile = "/run/powerdns-admin/pid";
diff --git a/nixos/tests/powerdns-admin.nix b/nixos/tests/powerdns-admin.nix
index b5a703e9d8da..c1b766900c5a 100644
--- a/nixos/tests/powerdns-admin.nix
+++ b/nixos/tests/powerdns-admin.nix
@@ -18,6 +18,11 @@ let
     SESSION_CACHELIB = cachelib.simple.SimpleCache()
   '';
 
+  # 2026.11.0+ requires SECRET_KEY >= 32 chars and a bcrypt SALT. TESTING and
+  # PDA_ALLOW_INSECURE_SECRETS are left unset so the startup checks still run.
+  testSecretKey = "nixos-test-secret-key-0123456789abcdef";
+  testSalt = "$2b$12$K3J9lJqK3Pq7o1nF0G6k3u";
+
   makeAppTest =
     name: configs:
     makeTest {
@@ -40,8 +45,8 @@ let
                 saltFile = "/etc/powerdns-admin/salt";
               };
               # It's insecure to have secrets in the world-readable nix store, but this is just a test
-              environment.etc."powerdns-admin/secret".text = "secret key";
-              environment.etc."powerdns-admin/salt".text = "salt";
+              environment.etc."powerdns-admin/secret".text = testSecretKey;
+              environment.etc."powerdns-admin/salt".text = testSalt;
               environment.systemPackages = [
                 (pkgs.writeShellScriptBin "run-test" config.system.build.testScript)
               ];
@@ -118,6 +123,16 @@ let
           set -euxo pipefail
           curl -sSf http://127.0.0.1:8000/
 
+          # The bundles are pre-built, check that the webfont resolves as well
+          curl -sSf http://127.0.0.1:8000/static/generated/main.css > /dev/null
+          curl -sSf http://127.0.0.1:8000/static/generated/main.js > /dev/null
+          font="$(curl -sSf http://127.0.0.1:8000/static/generated/main.css | grep -o 'url("[^"]*\.woff2")' | head -n1 | cut -d'"' -f2)"
+          test -n "$font"
+          curl -sSf "http://127.0.0.1:8000/static/generated/$font" > /dev/null
+
+          # Fails when the auth throttle table is missing
+          curl -sSf http://127.0.0.1:8000/healthcheck | grep -qx ok
+
           # Create account to check that the database migrations ran
           csrf_token="$(curl -sSfc session http://127.0.0.1:8000/register | grep _csrf_token | cut -d\" -f6)"
           # Outputs 'Redirecting' if successful
