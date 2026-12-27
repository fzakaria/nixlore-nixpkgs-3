From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/garm: adapt to garm 0.2.2
Date: Sun, 27 Dec 2026 18:17:01 +0000
Message-ID: <608155.patch.e6e61c8ce5e7@nixpkgs.nixlore.dev>
In-Reply-To: <608155@nixpkgs.nixlore.dev>
References: <608155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608155/commits/e6e61c8ce5e71d002aae68ebd7041c2640871218
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

garm 0.2.2 removed the mysql database backend and added postgresql.
Restrict database.backend to the supported backends, so that a mysql
configuration fails at evaluation instead of at startup, and start garm
after a local PostgreSQL server.

garm 0.2.2 also ignores [[github]] sections and no longer fills in the
URLs of the controller from [default] callback_url, metadata_url and
webhook_url, both without an error. Warn when they are set. Existing
installations keep what is already in the database: garm 0.2.1 only
imported [[github]] credentials into the database of an older release
and only filled in URLs that were empty.
---
 .../continuous-integration/garm-provision.nix | 15 +++++----
 .../services/continuous-integration/garm.nix  | 31 +++++++++++++++++--
 2 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/garm-provision.nix b/nixos/modules/services/continuous-integration/garm-provision.nix
index 6243763c14bd..635c5beeb34c 100644
--- a/nixos/modules/services/continuous-integration/garm-provision.nix
+++ b/nixos/modules/services/continuous-integration/garm-provision.nix
@@ -78,7 +78,8 @@ in
       type = lib.types.bool;
       default = false;
       description = ''
-        Whether to delete resources that don't match the configuration. Pools and scale sets are
+        Whether to delete what is not declared in
+        {option}`services.garm.provision.settings`. Pools and scale sets are
         deleted once the jobs on their runners finished.
       '';
     };
@@ -132,11 +133,13 @@ in
         }
       '';
       description = ''
-        The desired state of GARM: its admin user, the URLs of the controller,
-        and the endpoints, credentials, templates, repositories,
-        organizations and enterprises with their pools and scale sets. See
-        <https://github.com/katexochen/garm-reconcile> for the available
-        settings. The state is checked when the system is built.
+        The desired state of GARM, in the format that garm-reconcile reads.
+        See <https://github.com/katexochen/garm-reconcile> for what can be
+        declared. Settings that are not declared are reset to the defaults of
+        GARM. A new release of garm-reconcile may manage more settings, so
+        check its [release
+        notes](https://github.com/katexochen/garm-reconcile/releases) when
+        updating. The state is checked when the system is built.
 
         Any string can be given as `{ _secret = "/path/to/file"; }`, and is
         then read from that file when the state is applied. The files are
diff --git a/nixos/modules/services/continuous-integration/garm.nix b/nixos/modules/services/continuous-integration/garm.nix
index dc37fa36a15e..b4e08ea4f5db 100644
--- a/nixos/modules/services/continuous-integration/garm.nix
+++ b/nixos/modules/services/continuous-integration/garm.nix
@@ -47,6 +47,9 @@ let
 
   defaultPort = 9997;
 
+  # Start after a PostgreSQL server on the same machine, in case GARM uses it.
+  localPostgres = cfg.settings.database.backend == "postgresql" && config.services.postgresql.enable;
+
   # Binding the API to a privileged port needs additional capability.
   capabilities = lib.optional (cfg.settings.apiserver.port < 1024) "CAP_NET_BIND_SERVICE";
 in
@@ -76,7 +79,10 @@ in
             description = "Port the API server listens on.";
           };
           database.backend = lib.mkOption {
-            type = lib.types.str;
+            type = lib.types.enum [
+              "sqlite3"
+              "postgresql"
+            ];
             default = "sqlite3";
             description = "Database backend to use.";
           };
@@ -126,6 +132,27 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = lib.optionals (lib.versionAtLeast (lib.getVersion cfg.package) "0.2.2") (
+      lib.optional (cfg.settings ? github) ''
+        GARM 0.2.2 ignores services.garm.settings.github. Credentials already
+        in its database stay. Manage them with `garm-cli github credentials`
+        or services.garm.provision.settings.github.credentials.
+      ''
+      ++
+        lib.optional
+          (lib.any (name: cfg.settings.default or { } ? ${name}) [
+            "callback_url"
+            "metadata_url"
+            "webhook_url"
+          ])
+          ''
+            GARM 0.2.2 no longer applies callback_url, metadata_url and
+            webhook_url of services.garm.settings.default to the controller.
+            URLs it already has stay. Set them with `garm-cli controller update`
+            or services.garm.provision.settings.controller.
+          ''
+    );
+
     assertions = [
       {
         assertion = cfg.settings.jwt_auth ? secret;
@@ -144,7 +171,7 @@ in
       description = "GitHub Actions Runner Manager (garm)";
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
+      after = [ "network-online.target" ] ++ lib.optional localPostgres "postgresql.target";
       preStart = ''
         install -m 0600 ${configFile} "$RUNTIME_DIRECTORY/config.toml"
       ''
