From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] nixos/bitwarden-directory-connector-cli: keep state between runs
Date: Tue, 29 Dec 2026 09:56:44 +0000
Message-ID: <608865.patch.c3e67ec6a39c@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/c3e67ec6a39c0a94e45a2a4a3063458d691e8550
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095644._e6aAs-g9Ew8Ptri07IBpcOsNBKI9czHsb_s4iANba8@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector-cli.nix     | 35 ++++++++++---------
 .../bitwarden-directory-connector-cli.nix     | 23 +++++++++++-
 2 files changed, 40 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index c0d72fbc07b9..2826bd31c734 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -7,6 +7,13 @@
 with lib;
 let
   cfg = config.services.bitwarden-directory-connector-cli;
+
+  settings = pkgs.writeText "bitwarden-directory-connector-cli-settings.json" (
+    builtins.toJSON {
+      directoryLdap = builtins.fromJSON cfg.ldap.finalJSON;
+      sync = builtins.fromJSON cfg.sync.finalJSON;
+    }
+  );
 in
 {
   options.services.bitwarden-directory-connector-cli = {
@@ -289,36 +296,26 @@ in
         path = [ pkgs.jq ];
 
         environment = {
-          BITWARDENCLI_CONNECTOR_APPDATA_DIR = "/tmp";
+          BITWARDENCLI_CONNECTOR_APPDATA_DIR = "%S/bitwarden-directory-connector-cli";
           BITWARDENCLI_CONNECTOR_PLAINTEXT_SECRETS = "true";
         };
 
         preStart = ''
           set -eo pipefail
 
-          # create the config file
-          ${lib.getExe cfg.package} data-file
-          touch /tmp/data.json.tmp
-          chmod 600 /tmp/data.json{,.tmp}
-
           ${lib.getExe cfg.package} config server ${cfg.domain}
 
+          jq -s "add
+            | del(.accessToken)  # the API key may have changed, get a new token
+            | del(.lastUserSync) # re-fetch unchanged AD users, they may now match the filter
+          " data.json ${settings} > data.json.tmp
+          mv -f data.json.tmp data.json
+
           # now login to set credentials
           export BW_CLIENTID="$(< ${escapeShellArg cfg.secrets.bitwarden.client_path_id})"
           export BW_CLIENTSECRET="$(< ${escapeShellArg cfg.secrets.bitwarden.client_path_secret})"
           ${lib.getExe cfg.package} login
 
-          jq '.directoryLdap |= $ldap_data
-            | .organizationId |= $orgID
-            | .sync |= $sync_data' \
-            --argjson ldap_data ${escapeShellArg cfg.ldap.finalJSON} \
-            --arg orgID "''${BW_CLIENTID//organization.}" \
-            --argjson sync_data ${escapeShellArg cfg.sync.finalJSON} \
-            /tmp/data.json \
-            > /tmp/data.json.tmp
-
-          mv -f /tmp/data.json.tmp /tmp/data.json
-
           # final config
           ${lib.getExe cfg.package} config directory 0
           ${lib.getExe cfg.package} config ldap.password --secretfile ${cfg.secrets.ldap}
@@ -328,6 +325,10 @@ in
           Type = "oneshot";
           User = "${cfg.user}";
           PrivateTmp = true;
+          StateDirectory = "bitwarden-directory-connector-cli";
+          StateDirectoryMode = "0700";
+          UMask = "0077";
+          WorkingDirectory = "%S/bitwarden-directory-connector-cli";
           ExecStart = "${lib.getExe cfg.package} sync";
         };
       };
diff --git a/nixos/tests/bitwarden-directory-connector-cli.nix b/nixos/tests/bitwarden-directory-connector-cli.nix
index 9217ce11410b..be4608e35c14 100644
--- a/nixos/tests/bitwarden-directory-connector-cli.nix
+++ b/nixos/tests/bitwarden-directory-connector-cli.nix
@@ -89,6 +89,7 @@ in
           users = true;
           groups = true;
           memberAttribute = "member";
+          revisionDateAttribute = "modifyTimestamp"; # Sync incrementally
         };
         secrets = {
           ldap = "${pkgs.writeText "ldap-password" ldapPassword}";
@@ -99,6 +100,10 @@ in
         };
       };
 
+      specialisation.filtered.configuration = {
+        services.bitwarden-directory-connector-cli.sync.userFilter = "(cn=snoopy)";
+      };
+
       networking.firewall.allowedTCPPorts = [
         389
         vaultwardenPort
@@ -147,6 +152,12 @@ in
           return json.loads(server.succeed(shlex.join(command)))
 
 
+      def sync() -> str:
+          unit = "bitwarden-directory-connector-cli.service"
+          server.succeed(f"systemctl start {unit}", "journalctl --sync")
+          return server.succeed(f"journalctl --invocation=0 -u {unit}")
+
+
       start_all()
       server.wait_for_unit("openldap.service")
       server.wait_for_unit("vaultwarden.service")
@@ -210,7 +221,7 @@ in
       )
 
       with subtest("Sync users and groups from OpenLDAP to Vaultwarden"):
-          server.succeed("systemctl start bitwarden-directory-connector-cli.service")
+          sync()
 
           group_names = {
               group["id"]: group["name"]
@@ -254,5 +265,15 @@ in
           data = client.succeed(f"cat {data_file}")
           t.assertNotIn(secret, data)
           t.assertNotIn("${ldapPassword}", data)
+
+      # Catch upstream changes to the config schema used in the module
+      with subtest("Keep state between runs"):
+          t.assertIn("Synced 0 group(s) and 0 user(s).", sync())
+
+      with subtest("Sync unchanged users that match a new filter"):
+          server.succeed("/run/current-system/specialisation/filtered/bin/switch-to-configuration test")
+          t.assertIn("Synced 1 group(s) and 1 user(s).", sync())
+          server.succeed("/run/booted-system/bin/switch-to-configuration test")
+          t.assertIn("Synced 1 group(s) and 2 user(s).", sync())
     '';
 }
