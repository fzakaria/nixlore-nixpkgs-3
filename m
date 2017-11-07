From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: Store secrets in files rather than the store
Date: Tue, 07 Nov 2017 13:34:55 +0000
Message-ID: <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
In-Reply-To: <31358@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358/commits/f2fb706d19a78dec3960ae6dd840472c591a049f
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 10 ++++
 nixos/modules/services/misc/gitlab.nix     | 56 +++++++++++-----------
 nixos/tests/gitlab.nix                     | 10 ++--
 3 files changed, 44 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 1f26d4765b97..a8b80db1c9f0 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -97,6 +97,16 @@
        start org.nixos.nix-daemon</command>.
       </para>
      </listitem>
+     <listitem>
+       <para>
+         Several options for <literal>services.gitlab<literal> have been changed
+         into paths instead of strings and are no longer imported into the
+         store to avoid secrets being made world readable. To start Gitlab,
+         ensure that <literal>services.gitlab.databasePassword</literal> and all
+         options in <literal>services.gitlab.secrets</literal> are set to the
+         paths of the files that contain the relevant secrets.
+       </para>
+     </listitem>
     </itemizedlist>
    </listitem>
    <listitem>
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index d81aa5643e53..50203959f52a 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -14,16 +14,6 @@ let
   pathUrlQuote = url: replaceStrings ["/"] ["%2F"] url;
   pgSuperUser = config.services.postgresql.superUser;
 
-  databaseYml = ''
-    production:
-      adapter: postgresql
-      database: ${cfg.databaseName}
-      host: ${cfg.databaseHost}
-      password: ${cfg.databasePassword}
-      username: ${cfg.databaseUsername}
-      encoding: utf8
-  '';
-
   gitalyToml = pkgs.writeText "gitaly.toml" ''
     socket_path = "${lib.escape ["\""] gitalySocket}"
     bin_dir = "${cfg.packages.gitaly}/bin"
@@ -66,14 +56,6 @@ let
       url: redis://localhost:6379/
   '';
 
-  secretsYml = ''
-    production:
-      secret_key_base: ${cfg.secrets.secret}
-      otp_key_base: ${cfg.secrets.otp}
-      db_key_base: ${cfg.secrets.db}
-      openid_connect_signing_key: ${builtins.toJSON cfg.secrets.jws}
-  '';
-
   gitlabConfig = {
     # These are the default settings from config/gitlab.example.yml
     production = flip recursiveUpdate cfg.extraConfig {
@@ -246,7 +228,7 @@ in {
       };
 
       databasePassword = mkOption {
-        type = types.str;
+        type = types.path;
         description = "Gitlab database user password.";
       };
 
@@ -368,7 +350,7 @@ in {
       };
 
       secrets.secret = mkOption {
-        type = types.str;
+        type = types.path;
         description = ''
           The secret is used to encrypt variables in the DB. If
           you change or lose this key you will be unable to access variables
@@ -380,7 +362,7 @@ in {
       };
 
       secrets.db = mkOption {
-        type = types.str;
+        type = types.path;
         description = ''
           The secret is used to encrypt variables in the DB. If
           you change or lose this key you will be unable to access variables
@@ -392,7 +374,7 @@ in {
       };
 
       secrets.otp = mkOption {
-        type = types.str;
+        type = types.path;
         description = ''
           The secret is used to encrypt secrets for OTP tokens. If
           you change or lose this key, users which have 2FA enabled for login
@@ -404,7 +386,7 @@ in {
       };
 
       secrets.jws = mkOption {
-        type = types.str;
+        type = types.path;
         description = ''
           The secret is used to encrypt session keys. If you change or lose
           this key, users will be disconnected.
@@ -537,7 +519,9 @@ in {
     };
 
     systemd.services.gitlab = {
-      after = [ "network.target" "postgresql.service" "redis.service" ];
+      # keys.target is often used by NixOps deployments to indicate keys are present
+      after = [ "network.target" "postgresql.service" "redis.service" "keys.target" ];
+      wants = [ "keys.target" ];
       requires = [ "gitlab-sidekiq.service" ];
       wantedBy = [ "multi-user.target" ];
       environment = gitlabEnv;
@@ -595,13 +579,30 @@ in {
 
         # JSON is a subset of YAML
         ln -fs ${pkgs.writeText "gitlab.yml" (builtins.toJSON gitlabConfig)} ${cfg.statePath}/config/gitlab.yml
-        ln -fs ${pkgs.writeText "database.yml" databaseYml} ${cfg.statePath}/config/database.yml
-        ln -fs ${pkgs.writeText "secrets.yml" secretsYml} ${cfg.statePath}/config/secrets.yml
         ln -fs ${pkgs.writeText "unicorn.rb" unicornConfig} ${cfg.statePath}/config/unicorn.rb
 
         chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}/
         chmod -R ug+rwX,o-rwx+X ${cfg.statePath}/
 
+        cat > ${cfg.statePath}/config/secrets.yml << EOF
+        production:
+          secret_key_base: $(cat "${toString cfg.secrets.secret}")
+          otp_key_base: $(cat "${toString cfg.secrets.otp}")
+          db_key_base: $(cat "${toString cfg.secrets.db}")
+          jws_private_key: $(${pkgs.jq}/bin/jq -Rs . "${toString cfg.secrets.jws}")
+        EOF
+
+        DBPASSWORD=$(cat "${toString cfg.databasePassword}")
+        cat > ${cfg.statePath}/config/database.yml << EOF
+        production:
+          adapter: postgresql
+          database: ${cfg.databaseName}
+          host: ${cfg.databaseHost}
+          password: $DBPASSWORD
+          username: ${cfg.databaseUsername}
+          encoding: utf8
+        EOF
+
         # Install the shell required to push repositories
         ln -fs ${pkgs.writeText "config.yml" gitlabShellYml} "$GITLAB_SHELL_CONFIG_PATH"
         ln -fs ${cfg.packages.gitlab-shell}/hooks "$GITLAB_SHELL_HOOKS_PATH"
@@ -609,7 +610,8 @@ in {
 
         if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
           if ! test -e "${cfg.statePath}/db-created"; then
-            ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} psql postgres -c "CREATE ROLE ${cfg.databaseUsername} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${cfg.databasePassword}'"
+            ROLESQL="CREATE ROLE ${cfg.databaseUsername} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '$DBPASSWORD'"
+            ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} psql postgres <<< "$ROLESQL"
             ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} ${config.services.postgresql.package}/bin/createdb --owner ${cfg.databaseUsername} ${cfg.databaseName}
             touch "${cfg.statePath}/db-created"
           fi
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 3af2cbcd0988..2490255f2223 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -22,14 +22,14 @@ import ./make-test.nix ({ pkgs, ...} : {
       systemd.services.gitlab.serviceConfig.TimeoutStartSec = "10min";
       services.gitlab = {
         enable = true;
-        databasePassword = "dbPassword";
+        databasePassword = pkgs.writeText "dbPasswordFile" "dbPassword";
         secrets = {
-          secret = "secret";
-          otp = "otpsecret";
-          db = "dbsecret";
+          secret = pkgs.writeText "secretKeyFile" "secret";
+          otp    = pkgs.writeText "otpKeyFile"    "otpsecret";
+          db     = pkgs.writeText "dbKeyFile"     "dbsecret";
 
           # nix-shell -p openssl --run "openssl genrsa 2048"
-          jws = ''
+          jws = pkgs.writeText "jwsKeyFile" ''
             -----BEGIN RSA PRIVATE KEY-----
             MIIEpAIBAAKCAQEA13/qEio76OWUtWO0WIz9lWnsTWOU8Esv4sQHDq9PCEFsLt21
             PAXrlWhLjjWcxGfsrDwnh7YErGHYL62BMSxMdFJolaknlQK/O/V8UETDe45VoHM+
