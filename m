From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniflux: add credentials option
Date: Fri, 18 Dec 2026 22:42:17 +0000
Message-ID: <604435.patch.238c0668529a@nixpkgs.nixlore.dev>
In-Reply-To: <604435@nixpkgs.nixlore.dev>
References: <604435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604435/commits/238c0668529a56067b57d3e0d03accb48d1ed71c
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Hydrogen)
---
 nixos/modules/services/web-apps/miniflux.nix | 43 ++++++++++++++++++--
 nixos/tests/miniflux.nix                     | 14 +++++++
 2 files changed, 54 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 585f00b9891e..824a2010e843 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -17,6 +17,15 @@ let
   cfg = config.services.miniflux;
 
   boolToInt = b: if b then 1 else 0;
+
+  hasAdminUsername =
+    (cfg.config.ADMIN_USERNAME or null) != null
+    || (cfg.config.ADMIN_USERNAME_FILE or null) != null
+    || cfg.credentials ? ADMIN_USERNAME;
+  hasAdminPassword =
+    (cfg.config.ADMIN_PASSWORD or null) != null
+    || (cfg.config.ADMIN_PASSWORD_FILE or null) != null
+    || cfg.credentials ? ADMIN_PASSWORD;
 in
 
 {
@@ -102,14 +111,35 @@ in
         '';
         example = "/etc/nixos/miniflux-admin-credentials";
       };
+
+      credentials = mkOption {
+        type = types.attrsOf types.path;
+        default = { };
+        example = {
+          ADMIN_PASSWORD = "/run/secrets/miniflux/admin-password";
+          OAUTH2_CLIENT_SECRET = "/run/secrets/miniflux/oauth2-client-secret";
+        };
+        description = ''
+          Credentials loaded via systemd `LoadCredential=` and exposed to Miniflux
+          as `<NAME>_FILE` environment variables under `/run/credentials/miniflux.service/`,
+          which is readable under the service's AppArmor profile.
+
+          Accepts an attribute set mapping the Miniflux configuration variable name
+          (without the `_FILE` suffix) to the secret file path on disk.
+          See <https://miniflux.app/docs/configuration.html> for supported `*_FILE` variables.
+        '';
+      };
     };
   };
 
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.config.CREATE_ADMIN == 0 || cfg.adminCredentialsFile != null;
-        message = "services.miniflux.adminCredentialsFile must be set if services.miniflux.config.CREATE_ADMIN is 1";
+        assertion =
+          cfg.config.CREATE_ADMIN == 0
+          || cfg.adminCredentialsFile != null
+          || (hasAdminUsername && hasAdminPassword);
+        message = "services.miniflux.adminCredentialsFile, or ADMIN_USERNAME(_FILE) and ADMIN_PASSWORD(_FILE) via services.miniflux.config or services.miniflux.credentials, must be set if services.miniflux.config.CREATE_ADMIN is 1";
       }
     ];
 
@@ -163,6 +193,9 @@ in
         RuntimeDirectory = "miniflux";
         RuntimeDirectoryMode = "0750";
         EnvironmentFile = lib.mkIf (cfg.adminCredentialsFile != null) cfg.adminCredentialsFile;
+        LoadCredential = lib.mkIf (cfg.credentials != { }) (
+          lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials
+        );
         WatchdogSec = 60;
         WatchdogSignal = "SIGKILL";
         Restart = "always";
@@ -200,7 +233,11 @@ in
         UMask = "0077";
       };
 
-      environment = lib.mapAttrs (_: toString) (lib.filterAttrs (_: v: v != null) cfg.config);
+      environment =
+        lib.mapAttrs (_: toString) (lib.filterAttrs (_: v: v != null) cfg.config)
+        // lib.mapAttrs' (
+          name: _: lib.nameValuePair "${name}_FILE" "/run/credentials/miniflux.service/${name}"
+        ) cfg.credentials;
     };
     environment.systemPackages = [ cfg.package ];
 
diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
index 549dd4966439..d77fe0cedd46 100644
--- a/nixos/tests/miniflux.nix
+++ b/nixos/tests/miniflux.nix
@@ -15,6 +15,7 @@ let
     ADMIN_USERNAME=${username}
     ADMIN_PASSWORD=${password}
   '';
+  adminPasswordFile = pkgs.writeText "admin-password" password;
   postgresPassword = "correcthorsebatterystaple";
   postgresPasswordFile = pkgs.writeText "pgpass" ''
     *:*:*:*:${postgresPassword}
@@ -100,6 +101,17 @@ in
           chmod 600 /run/miniflux/pgpass
         '';
       };
+
+    credentials =
+      { ... }:
+      {
+        security.apparmor.enable = true;
+        services.miniflux = {
+          enable = true;
+          config.ADMIN_USERNAME = username;
+          credentials.ADMIN_PASSWORD = adminPasswordFile;
+        };
+      };
   };
   testScript = ''
     def runTest(machine, port, user):
@@ -114,11 +126,13 @@ in
     default.start()
     withoutSudo.start()
     customized.start()
+    credentials.start()
     postgresTcp.start()
 
     runTest(default, ${toString defaultPort}, "${defaultUsername}:${defaultPassword}")
     runTest(withoutSudo, ${toString defaultPort}, "${defaultUsername}:${defaultPassword}")
     runTest(customized, ${toString port}, "${username}:${password}")
+    runTest(credentials, ${toString defaultPort}, "${username}:${password}")
 
     postgresTcp.wait_for_unit("postgresql.target")
     externalDb.start()
