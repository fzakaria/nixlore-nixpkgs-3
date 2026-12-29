From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] nixos/bitwarden-directory-connector-cli: support multiple organizations
Date: Tue, 29 Dec 2026 22:17:37 +0000
Message-ID: <609169.patch.d0118ddeb6e4@nixpkgs.nixlore.dev>
In-Reply-To: <609169@nixpkgs.nixlore.dev>
References: <609169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609169/commits/d0118ddeb6e49c021d59c8b10c832f52af01c497
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../bitwarden-directory-connector-cli.nix     | 426 ++++++++++--------
 .../bitwarden-directory-connector-cli.nix     | 111 +++--
 3 files changed, 309 insertions(+), 230 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 154e9057eb7f..3e7d383664bd 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -140,6 +140,8 @@
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
   - `nemo-seahorse` is now a Nemo action instead of a Nemo extension. Install it directly with `environment.systemPackages` instead of overriding `nemo-with-extensions`.
 
+- `services.bitwarden-directory-connector-cli` can now sync to multiple organizations with [](#opt-services.bitwarden-directory-connector-cli.organizations). The old `sync` and `secrets.bitwarden` options still work but emit a warning. They apply to an organization named `default`, which runs as `bitwarden-directory-connector-cli-default.service`.
+
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 15eed5b60c03..615378e8d193 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -23,11 +23,24 @@ let
     }
     .${cfg.directory};
 
-  settings = pkgs.writeText "bitwarden-directory-connector-cli-settings.json" (
-    builtins.toJSON (directory.settings // { sync = builtins.fromJSON cfg.sync.finalJSON; })
-  );
+  settings =
+    organization:
+    pkgs.writeText "bitwarden-directory-connector-cli-settings.json" (
+      builtins.toJSON (directory.settings // { sync = builtins.fromJSON organization.sync.finalJSON; })
+    );
 in
 {
+  imports = [
+    (mkRenamedOptionModule
+      [ "services" "bitwarden-directory-connector-cli" "sync" ]
+      [ "services" "bitwarden-directory-connector-cli" "organizations" "default" "sync" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "bitwarden-directory-connector-cli" "secrets" "bitwarden" ]
+      [ "services" "bitwarden-directory-connector-cli" "organizations" "default" "secrets" ]
+    )
+  ];
+
   options.services.bitwarden-directory-connector-cli = {
     enable = mkEnableOption "Bitwarden Directory Connector";
 
@@ -51,6 +64,12 @@ in
       description = "The interval when to run the connector. This uses systemd's OnCalendar syntax.";
     };
 
+    randomizedDelaySec = mkOption {
+      type = types.str;
+      default = "5m";
+      description = "How far to spread out the start times of the organizations. This uses systemd's time span syntax.";
+    };
+
     directory = mkOption {
       type = types.enum [
         "ldap"
@@ -163,133 +182,162 @@ in
       };
     };
 
-    sync = mkOption {
+    organizations = mkOption {
       description = ''
-        Options to configure what gets synced.
-        If you used the desktop application to test the configuration you can find the settings by searching for `sync` in `~/.config/Bitwarden\ Directory\ Connector/data.json`.
-      '';
-      default = { };
-      type = types.submodule (
-        {
-          config,
-          options,
-          ...
-        }:
-        {
-          freeformType = types.attrsOf (pkgs.formats.json { }).type;
+        Bitwarden or Vaultwarden organizations to sync to.
 
-          config.finalJSON = builtins.toJSON (
-            removeAttrs config (
-              filter (x: x == "finalJSON" || !options.${x}.isDefined or false) (attrNames options)
-            )
-          );
+        The connector skips the import if nothing changed in the directory. To force a full import, reset its saved state:
 
+        ```sh
+        systemctl clean --what=state bitwarden-directory-connector-cli-<name>.service
+        ```
+      '';
+      default = { };
+      type = types.attrsOf (
+        types.submodule {
           options = {
-            finalJSON = mkOption {
-              type = (pkgs.formats.json { }).type;
-              internal = true;
-              readOnly = true;
-              visible = false;
+            sync = mkOption {
+              description = ''
+                Options to configure what gets synced.
+                If you used the desktop application to test the configuration you can find the settings by searching for `sync` in `~/.config/Bitwarden\ Directory\ Connector/data.json`.
+              '';
+              default = { };
+              type = types.submodule (
+                {
+                  config,
+                  options,
+                  ...
+                }:
+                {
+                  freeformType = types.attrsOf (pkgs.formats.json { }).type;
+
+                  config.finalJSON = builtins.toJSON (
+                    removeAttrs config (
+                      filter (x: x == "finalJSON" || !options.${x}.isDefined or false) (attrNames options)
+                    )
+                  );
+
+                  options = {
+                    finalJSON = mkOption {
+                      type = (pkgs.formats.json { }).type;
+                      internal = true;
+                      readOnly = true;
+                      visible = false;
+                    };
+
+                    removeDisabled = mkOption {
+                      type = types.bool;
+                      default = true;
+                      description = "Remove users from Bitwarden groups if no longer in the LDAP group.";
+                    };
+
+                    overwriteExisting = mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = "Remove and re-add users/groups, See <https://bitwarden.com/help/user-group-filters/#overwriting-syncs> for more details.";
+                    };
+
+                    largeImport = mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = "Enable if you are syncing more than 2000 users/groups.";
+                    };
+
+                    memberAttribute = mkOption {
+                      type = types.str;
+                      description = "Attribute that lists members in a LDAP group.";
+                      example = "uniqueMember";
+                    };
+
+                    creationDateAttribute = mkOption {
+                      type = types.str;
+                      description = "Attribute that lists a user's creation date.";
+                      example = "whenCreated";
+                    };
+
+                    useEmailPrefixSuffix = mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = "If a user has no email address, combine a username prefix with a suffix value to form an email.";
+                    };
+                    emailPrefixAttribute = mkOption {
+                      type = types.str;
+                      description = "The attribute that contains the users username.";
+                      example = "accountName";
+                    };
+                    emailSuffix = mkOption {
+                      type = types.str;
+                      description = "Suffix for the email, normally @example.com.";
+                      example = "@example.com";
+                    };
+
+                    users = mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = "Sync users.";
+                    };
+                    userPath = mkOption {
+                      type = types.str;
+                      description = "User directory, relative to root.";
+                      default = "ou=users";
+                    };
+                    userObjectClass = mkOption {
+                      type = types.str;
+                      description = "Class that users must have.";
+                      default = "inetOrgPerson";
+                    };
+                    userEmailAttribute = mkOption {
+                      type = types.str;
+                      description = "Attribute for a users email.";
+                      default = "mail";
+                    };
+                    userFilter = mkOption {
+                      type = types.str;
+                      description = "LDAP or [Entra ID](https://bitwarden.com/help/microsoft-entra-id/#specify-sync-filters) filter for users.";
+                      example = "(memberOf=cn=sales,ou=groups,dc=example,dc=com)";
+                      default = "";
+                    };
+
+                    groups = mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = "Whether to sync LDAP groups into Bitwarden.";
+                    };
+                    groupPath = mkOption {
+                      type = types.str;
+                      description = "Group directory, relative to root.";
+                      default = "ou=groups";
+                    };
+                    groupObjectClass = mkOption {
+                      type = types.str;
+                      description = "A class that groups will have.";
+                      default = "groupOfNames";
+                    };
+                    groupNameAttribute = mkOption {
+                      type = types.str;
+                      description = "Attribute for a name of group.";
+                      default = "cn";
+                    };
+                    groupFilter = mkOption {
+                      type = types.str;
+                      description = "LDAP or [Entra ID](https://bitwarden.com/help/microsoft-entra-id/#specify-sync-filters) filter for groups.";
+                      example = "(cn=sales)";
+                      default = "";
+                    };
+                  };
+                }
+              );
             };
 
-            removeDisabled = mkOption {
-              type = types.bool;
-              default = true;
-              description = "Remove users from bitwarden groups if no longer in the ldap group.";
-            };
-
-            overwriteExisting = mkOption {
-              type = types.bool;
-              default = false;
-              description = "Remove and re-add users/groups, See <https://bitwarden.com/help/user-group-filters/#overwriting-syncs> for more details.";
-            };
-
-            largeImport = mkOption {
-              type = types.bool;
-              default = false;
-              description = "Enable if you are syncing more than 2000 users/groups.";
-            };
-
-            memberAttribute = mkOption {
-              type = types.str;
-              description = "Attribute that lists members in a LDAP group.";
-              example = "uniqueMember";
-            };
-
-            creationDateAttribute = mkOption {
-              type = types.str;
-              description = "Attribute that lists a user's creation date.";
-              example = "whenCreated";
-            };
-
-            useEmailPrefixSuffix = mkOption {
-              type = types.bool;
-              default = false;
-              description = "If a user has no email address, combine a username prefix with a suffix value to form an email.";
-            };
-            emailPrefixAttribute = mkOption {
-              type = types.str;
-              description = "The attribute that contains the users username.";
-              example = "accountName";
-            };
-            emailSuffix = mkOption {
-              type = types.str;
-              description = "Suffix for the email, normally @example.com.";
-              example = "@example.com";
-            };
-
-            users = mkOption {
-              type = types.bool;
-              default = false;
-              description = "Sync users.";
-            };
-            userPath = mkOption {
-              type = types.str;
-              description = "User directory, relative to root.";
-              default = "ou=users";
-            };
-            userObjectClass = mkOption {
-              type = types.str;
-              description = "Class that users must have.";
-              default = "inetOrgPerson";
-            };
-            userEmailAttribute = mkOption {
-              type = types.str;
-              description = "Attribute for a users email.";
-              default = "mail";
-            };
-            userFilter = mkOption {
-              type = types.str;
-              description = "LDAP or [Entra ID](https://bitwarden.com/help/microsoft-entra-id/#specify-sync-filters) filter for users.";
-              example = "(memberOf=cn=sales,ou=groups,dc=example,dc=com)";
-              default = "";
-            };
-
-            groups = mkOption {
-              type = types.bool;
-              default = false;
-              description = "Whether to sync ldap groups into BitWarden.";
-            };
-            groupPath = mkOption {
-              type = types.str;
-              description = "Group directory, relative to root.";
-              default = "ou=groups";
-            };
-            groupObjectClass = mkOption {
-              type = types.str;
-              description = "A class that groups will have.";
-              default = "groupOfNames";
-            };
-            groupNameAttribute = mkOption {
-              type = types.str;
-              description = "Attribute for a name of group.";
-              default = "cn";
-            };
-            groupFilter = mkOption {
-              type = types.str;
-              description = "LDAP or [Entra ID](https://bitwarden.com/help/microsoft-entra-id/#specify-sync-filters) filter for groups.";
-              example = "(cn=sales)";
-              default = "";
+            secrets = {
+              client_path_id = mkOption {
+                type = types.str;
+                description = "Path to file that contains Client ID.";
+              };
+              client_path_secret = mkOption {
+                type = types.str;
+                description = "Path to file that contains Client Secret.";
+              };
             };
           };
         }
@@ -306,21 +354,17 @@ in
         type = types.str;
         description = "Path to file that contains the client secret of the Entra ID app registration.";
       };
-
-      bitwarden = {
-        client_path_id = mkOption {
-          type = types.str;
-          description = "Path to file that contains Client ID.";
-        };
-        client_path_secret = mkOption {
-          type = types.str;
-          description = "Path to file that contains Client Secret.";
-        };
-      };
     };
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.organizations != { };
+        message = "services.bitwarden-directory-connector-cli.organizations needs at least one organization.";
+      }
+    ];
+
     users.groups."${cfg.user}" = { };
     users.users."${cfg.user}" = {
       isSystemUser = true;
@@ -328,59 +372,67 @@ in
     };
 
     systemd = {
-      timers.bitwarden-directory-connector-cli = {
-        description = "Sync timer for Bitwarden Directory Connector";
-        wantedBy = [ "timers.target" ];
-        after = [ "network-online.target" ];
-        wants = [ "network-online.target" ];
-        timerConfig = {
-          OnCalendar = cfg.interval;
-          Unit = "bitwarden-directory-connector-cli.service";
-          Persistent = true;
-        };
-      };
+      timers = mapAttrs' (
+        name: _:
+        nameValuePair "bitwarden-directory-connector-cli-${name}" {
+          description = "Sync timer for Bitwarden Directory Connector (${name})";
+          wantedBy = [ "timers.target" ];
+          after = [ "network-online.target" ];
+          wants = [ "network-online.target" ];
+          timerConfig = {
+            OnCalendar = cfg.interval;
+            RandomizedDelaySec = cfg.randomizedDelaySec;
+            FixedRandomDelay = true;
+            Unit = "bitwarden-directory-connector-cli-${name}.service";
+            Persistent = true;
+          };
+        }
+      ) cfg.organizations;
 
-      services.bitwarden-directory-connector-cli = {
-        description = "Main process for Bitwarden Directory Connector";
-        path = [ pkgs.jq ];
-
-        environment = {
-          BITWARDENCLI_CONNECTOR_APPDATA_DIR = "%S/bitwarden-directory-connector-cli";
-          BITWARDENCLI_CONNECTOR_PLAINTEXT_SECRETS = "true";
-        };
-
-        preStart = ''
-          set -eo pipefail
-
-          ${lib.getExe cfg.package} config server ${cfg.domain}
-
-          jq -s "add
-            | del(.accessToken)  # the API key may have changed, get a new token
-            | del(.lastUserSync) # re-fetch unchanged AD users, they may now match the filter
-          " data.json ${settings} > data.json.tmp
-          mv -f data.json.tmp data.json
-
-          # now login to set credentials
-          export BW_CLIENTID="$(< ${escapeShellArg cfg.secrets.bitwarden.client_path_id})"
-          export BW_CLIENTSECRET="$(< ${escapeShellArg cfg.secrets.bitwarden.client_path_secret})"
-          ${lib.getExe cfg.package} login
-
-          # final config
-          ${lib.getExe cfg.package} config directory ${toString directory.type}
-          ${lib.getExe cfg.package} config ${directory.secret} --secretfile ${cfg.secrets.${cfg.directory}}
-        '';
-
-        serviceConfig = {
-          Type = "oneshot";
-          User = "${cfg.user}";
-          PrivateTmp = true;
-          StateDirectory = "bitwarden-directory-connector-cli";
-          StateDirectoryMode = "0700";
-          UMask = "0077";
-          WorkingDirectory = "%S/bitwarden-directory-connector-cli";
-          ExecStart = "${lib.getExe cfg.package} sync";
-        };
-      };
+      services = mapAttrs' (
+        name: organization:
+        nameValuePair "bitwarden-directory-connector-cli-${name}" {
+          description = "Main process for Bitwarden Directory Connector (${name})";
+          path = [ pkgs.jq ];
+
+          environment = {
+            BITWARDENCLI_CONNECTOR_APPDATA_DIR = "%S/bitwarden-directory-connector-cli-${name}";
+            BITWARDENCLI_CONNECTOR_PLAINTEXT_SECRETS = "true";
+          };
+
+          preStart = ''
+            set -eo pipefail
+
+            ${lib.getExe cfg.package} config server ${cfg.domain}
+
+            jq -s "add
+              | del(.accessToken)  # the API key may have changed, get a new token
+              | del(.lastUserSync) # re-fetch unchanged AD users, they may now match the filter
+            " data.json ${settings organization} > data.json.tmp
+            mv -f data.json.tmp data.json
+
+            # now login to set credentials
+            export BW_CLIENTID="$(< ${escapeShellArg organization.secrets.client_path_id})"
+            export BW_CLIENTSECRET="$(< ${escapeShellArg organization.secrets.client_path_secret})"
+            ${lib.getExe cfg.package} login
+
+            # final config
+            ${lib.getExe cfg.package} config directory ${toString directory.type}
+            ${lib.getExe cfg.package} config ${directory.secret} --secretfile ${cfg.secrets.${cfg.directory}}
+          '';
+
+          serviceConfig = {
+            Type = "oneshot";
+            User = "${cfg.user}";
+            PrivateTmp = true;
+            StateDirectory = "bitwarden-directory-connector-cli-${name}";
+            StateDirectoryMode = "0700";
+            UMask = "0077";
+            WorkingDirectory = "%S/bitwarden-directory-connector-cli-${name}";
+            ExecStart = "${lib.getExe cfg.package} sync";
+          };
+        }
+      ) cfg.organizations;
     };
   };
 
diff --git a/nixos/tests/bitwarden-directory-connector-cli.nix b/nixos/tests/bitwarden-directory-connector-cli.nix
index fdec1fb109ee..0097e21ac484 100644
--- a/nixos/tests/bitwarden-directory-connector-cli.nix
+++ b/nixos/tests/bitwarden-directory-connector-cli.nix
@@ -85,23 +85,35 @@ in
           rootPath = ldapSuffix;
           username = ldapUser;
         };
-        sync = {
-          users = true;
-          groups = true;
-          memberAttribute = "member";
-          revisionDateAttribute = "modifyTimestamp"; # Simulate AD
-        };
-        secrets = {
-          ldap = "${pkgs.writeText "ldap-password" ldapPassword}";
-          bitwarden = {
-            client_path_id = "/run/bwdc-client-id";
-            client_path_secret = "/run/bwdc-client-secret";
+        secrets.ldap = "${pkgs.writeText "ldap-password" ldapPassword}";
+        organizations = {
+          peanuts = {
+            sync = {
+              users = true;
+              groups = true;
+              memberAttribute = "member";
+              revisionDateAttribute = "modifyTimestamp"; # Simulate AD
+            };
+            secrets = {
+              client_path_id = "/run/peanuts-id";
+              client_path_secret = "/run/peanuts-secret";
+            };
+          };
+          doghouse = {
+            sync = {
+              users = true;
+              userFilter = "(cn=snoopy)";
+            };
+            secrets = {
+              client_path_id = "/run/doghouse-id";
+              client_path_secret = "/run/doghouse-secret";
+            };
           };
         };
       };
 
       specialisation.filtered.configuration = {
-        services.bitwarden-directory-connector-cli.sync.userFilter = "(cn=snoopy)";
+        services.bitwarden-directory-connector-cli.organizations.peanuts.sync.userFilter = "(cn=snoopy)";
       };
 
       networking.firewall.allowedTCPPorts = [
@@ -133,7 +145,7 @@ in
       settings = pkgs.writeText "settings.json" (
         builtins.toJSON {
           directoryLdap = builtins.fromJSON cfg.ldap.finalJSON;
-          sync = builtins.fromJSON cfg.sync.finalJSON;
+          sync = builtins.fromJSON cfg.organizations.peanuts.sync.finalJSON;
         }
       );
     in
@@ -152,8 +164,8 @@ in
           return json.loads(server.succeed(shlex.join(command)))
 
 
-      def sync() -> str:
-          unit = "bitwarden-directory-connector-cli.service"
+      def sync(name: str) -> str:
+          unit = f"bitwarden-directory-connector-cli-{name}.service"
           server.succeed(f"systemctl start {unit}", "journalctl --sync")
           return server.succeed(f"journalctl --invocation=0 -u {unit}")
 
@@ -198,46 +210,59 @@ in
           "-d", "deviceName=test",
       )["access_token"]
 
+
       # Create an organization and an API key for the connector to log in with
-      organization = request(
-          "/api/organizations",
-          data={
-              "name": "Example",
-              "billingEmail": owner,
-              "collectionName": "collection",
-              "key": "key",
-              "planType": 0,
-          },
-          token=token,
-      )["id"]
-      secret = request(
-          f"/api/organizations/{organization}/api-key",
-          data={"masterPasswordHash": "hash"},
-          token=token,
-      )["apiKey"]
-      server.succeed(
-          f"echo organization.{organization} > /run/bwdc-client-id",
-          f"echo {secret} > /run/bwdc-client-secret",
-      )
+      def create_organization(name: str) -> tuple[str, str]:
+          organization = request(
+              "/api/organizations",
+              data={
+                  "name": name,
+                  "billingEmail": owner,
+                  "collectionName": "collection",
+                  "key": "key",
+                  "planType": 0,
+              },
+              token=token,
+          )["id"]
+          secret = request(
+              f"/api/organizations/{organization}/api-key",
+              data={"masterPasswordHash": "hash"},
+              token=token,
+          )["apiKey"]
+          server.succeed(
+              f"echo organization.{organization} > /run/{name}-id",
+              f"echo {secret} > /run/{name}-secret",
+          )
+          return organization, secret
 
-      with subtest("Sync users and groups from OpenLDAP to Vaultwarden"):
-          sync()
 
+      def members(organization: str) -> dict[str, list[str]]:
           group_names = {
               group["id"]: group["name"]
               for group in request(f"/api/organizations/{organization}/groups", token=token)["data"]
           }
-          members = {
+          return {
               member["email"]: [group_names[group_id] for group_id in member["groups"]]
               for member in request(
                   f"/api/organizations/{organization}/users?includeGroups=true", token=token
               )["data"]
           }
+
+
+      peanuts, secret = create_organization("peanuts")
+      doghouse, _ = create_organization("doghouse")
+
+      with subtest("Sync users and groups from OpenLDAP to Vaultwarden"):
+          sync("peanuts")
           t.assertEqual(
-              members,
+              members(peanuts),
               {owner: [], "snoopy@example.org": ["beagles"], "woodstock@example.org": []},
           )
 
+      with subtest("Sync organizations separately"):
+          sync("doghouse")
+          t.assertEqual(members(doghouse), {owner: [], "snoopy@example.org": []})
+
       with subtest("Sync as a user with secrets in the keyring"):
           client.wait_until_tty_matches("1", "login: ")
           client.send_chars("charlie\n")
@@ -251,7 +276,7 @@ in
               return client.succeed(f"su - charlie -c {shlex.quote(command)}")
 
           connector("config", "server", "${vaultwardenUrl}")
-          connector("login", f"organization.{organization}", secret)
+          connector("login", f"organization.{peanuts}", secret)
 
           data_file = shlex.quote(connector("data-file").strip())
           client.succeed(
@@ -268,12 +293,12 @@ in
 
       # Catch upstream changes to the config schema used in the module
       with subtest("Keep state between runs"):
-          t.assertIn("Synced 0 group(s) and 0 user(s).", sync())
+          t.assertIn("Synced 0 group(s) and 0 user(s).", sync("peanuts"))
 
       with subtest("Sync unchanged users that match a new filter"):
           server.succeed("/run/current-system/specialisation/filtered/bin/switch-to-configuration test")
-          t.assertIn("Synced 1 group(s) and 1 user(s).", sync())
+          t.assertIn("Synced 1 group(s) and 1 user(s).", sync("peanuts"))
           server.succeed("/run/booted-system/bin/switch-to-configuration test")
-          t.assertIn("Synced 1 group(s) and 2 user(s).", sync())
+          t.assertIn("Synced 1 group(s) and 2 user(s).", sync("peanuts"))
     '';
 }
