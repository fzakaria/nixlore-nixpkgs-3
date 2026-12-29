From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] nixos/tests/bitwarden-directory-connector{,-cli}: init
Date: Tue, 29 Dec 2026 09:56:33 +0000
Message-ID: <608865.patch.c7f0a62e229b@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/c7f0a62e229b962cd8680510d49085fa018eb88d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095633.FypKVldq8ttFp958KWUWX-UJRf6bxF_kBqm5OvIQ8qQ@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/tests/all-tests.nix                     |   2 +
 .../bitwarden-directory-connector-cli.nix     | 258 ++++++++++++++++++
 nixos/tests/bitwarden-directory-connector.nix |  50 ++++
 .../bitwarden-directory-connector/package.nix |   5 +
 4 files changed, 315 insertions(+)
 create mode 100644 nixos/tests/bitwarden-directory-connector-cli.nix
 create mode 100644 nixos/tests/bitwarden-directory-connector.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..b15d6edfec9e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -365,6 +365,8 @@ in
   bitbox-bridge = runTest ./bitbox-bridge.nix;
   bitcoind = runTest ./bitcoind.nix;
   bittorrent = runTest ./bittorrent.nix;
+  bitwarden-directory-connector = runTest ./bitwarden-directory-connector.nix;
+  bitwarden-directory-connector-cli = runTest ./bitwarden-directory-connector-cli.nix;
   blockbook-frontend = runTest ./blockbook-frontend.nix;
   blocky = runTest ./blocky.nix;
   bluesky-pds = runTest ./bluesky-pds.nix;
diff --git a/nixos/tests/bitwarden-directory-connector-cli.nix b/nixos/tests/bitwarden-directory-connector-cli.nix
new file mode 100644
index 000000000000..9217ce11410b
--- /dev/null
+++ b/nixos/tests/bitwarden-directory-connector-cli.nix
@@ -0,0 +1,258 @@
+{ pkgs, ... }:
+let
+  ldapSuffix = "dc=example,dc=org";
+  ldapUser = "cn=admin,${ldapSuffix}";
+  ldapPassword = "ldap-password";
+  userPassword = "user-password";
+  vaultwardenPort = 8000;
+  vaultwardenUrl = "http://server:${toString vaultwardenPort}";
+in
+{
+  name = "bitwarden-directory-connector-cli";
+  meta = {
+    inherit (pkgs.bitwarden-directory-connector-cli.meta) maintainers;
+  };
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      services.openldap = {
+        enable = true;
+        settings.children = {
+          "cn=schema".includes = [
+            "${pkgs.openldap}/etc/schema/core.ldif"
+            "${pkgs.openldap}/etc/schema/cosine.ldif"
+            "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
+          ];
+          "olcDatabase={1}mdb".attrs = {
+            objectClass = [
+              "olcDatabaseConfig"
+              "olcMdbConfig"
+            ];
+            olcDatabase = "{1}mdb";
+            olcDbDirectory = "/var/lib/openldap/db";
+            olcSuffix = ldapSuffix;
+            olcRootDN = ldapUser;
+            olcRootPW = ldapPassword;
+          };
+        };
+        declarativeContents.${ldapSuffix} = ''
+          dn: ${ldapSuffix}
+          objectClass: domain
+          dc: example
+
+          dn: ou=users,${ldapSuffix}
+          objectClass: organizationalUnit
+          ou: users
+
+          dn: ou=groups,${ldapSuffix}
+          objectClass: organizationalUnit
+          ou: groups
+
+          dn: cn=snoopy,ou=users,${ldapSuffix}
+          objectClass: inetOrgPerson
+          cn: snoopy
+          sn: snoopy
+          mail: snoopy@example.org
+
+          dn: cn=woodstock,ou=users,${ldapSuffix}
+          objectClass: inetOrgPerson
+          cn: woodstock
+          sn: woodstock
+          mail: woodstock@example.org
+
+          dn: cn=beagles,ou=groups,${ldapSuffix}
+          objectClass: groupOfNames
+          cn: beagles
+          member: cn=snoopy,ou=users,${ldapSuffix}
+        '';
+      };
+
+      services.vaultwarden = {
+        enable = true;
+        config = {
+          ROCKET_ADDRESS = "::";
+          ROCKET_PORT = vaultwardenPort;
+          ORG_GROUPS_ENABLED = true;
+        };
+      };
+
+      services.bitwarden-directory-connector-cli = {
+        enable = true;
+        domain = vaultwardenUrl;
+        ldap = {
+          hostname = "server";
+          rootPath = ldapSuffix;
+          username = ldapUser;
+        };
+        sync = {
+          users = true;
+          groups = true;
+          memberAttribute = "member";
+        };
+        secrets = {
+          ldap = "${pkgs.writeText "ldap-password" ldapPassword}";
+          bitwarden = {
+            client_path_id = "/run/bwdc-client-id";
+            client_path_secret = "/run/bwdc-client-secret";
+          };
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = [
+        389
+        vaultwardenPort
+      ];
+    };
+
+  nodes.client =
+    { pkgs, ... }:
+    {
+      services.oo7.enable = true;
+
+      users.users.charlie = {
+        isNormalUser = true;
+        password = userPassword;
+      };
+
+      environment.systemPackages = [
+        pkgs.bitwarden-directory-connector-cli
+        pkgs.jq
+      ];
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.server.services.bitwarden-directory-connector-cli;
+      settings = pkgs.writeText "settings.json" (
+        builtins.toJSON {
+          directoryLdap = builtins.fromJSON cfg.ldap.finalJSON;
+          sync = builtins.fromJSON cfg.sync.finalJSON;
+        }
+      );
+    in
+    ''
+      import json
+      import shlex
+      from typing import Any
+
+
+      def request(path: str, *args: str, data: Any = None, token: str = "") -> Any:
+          command = ["curl", "-sSf", "${vaultwardenUrl}" + path, *args]
+          if data is not None:
+              command += ["--json", json.dumps(data)]
+          if token:
+              command += ["-H", f"Authorization: Bearer {token}"]
+          return json.loads(server.succeed(shlex.join(command)))
+
+
+      start_all()
+      server.wait_for_unit("openldap.service")
+      server.wait_for_unit("vaultwarden.service")
+      server.wait_for_open_port(${toString vaultwardenPort})
+
+      owner = "charlie@example.org"
+
+      # Sign up and log in
+      verification_token = request(
+          "/identity/accounts/register/send-verification-email",
+          data={"email": owner, "name": "Charlie Brown"},
+      )
+      request(
+          "/identity/accounts/register/finish",
+          data={
+              "email": owner,
+              "emailVerificationToken": verification_token,
+              "kdf": 0,
+              "kdfIterations": 600000,
+              "masterPasswordHash": "hash",
+              "userSymmetricKey": "key",
+              "userAsymmetricKeys": {
+                  "publicKey": "key",
+                  "encryptedPrivateKey": "key",
+              },
+          },
+      )
+      token = request(
+          "/identity/connect/token",
+          "-H", "Bitwarden-Client-Version: ${pkgs.vaultwarden.webvault.version}",
+          "-d", "grant_type=password",
+          "-d", f"username={owner}",
+          "-d", "password=hash",
+          "-d", "scope=api offline_access",
+          "-d", "client_id=web",
+          "-d", "deviceType=9",
+          "-d", "deviceIdentifier=00000000-0000-0000-0000-000000000000",
+          "-d", "deviceName=test",
+      )["access_token"]
+
+      # Create an organization and an API key for the connector to log in with
+      organization = request(
+          "/api/organizations",
+          data={
+              "name": "Example",
+              "billingEmail": owner,
+              "collectionName": "collection",
+              "key": "key",
+              "planType": 0,
+          },
+          token=token,
+      )["id"]
+      secret = request(
+          f"/api/organizations/{organization}/api-key",
+          data={"masterPasswordHash": "hash"},
+          token=token,
+      )["apiKey"]
+      server.succeed(
+          f"echo organization.{organization} > /run/bwdc-client-id",
+          f"echo {secret} > /run/bwdc-client-secret",
+      )
+
+      with subtest("Sync users and groups from OpenLDAP to Vaultwarden"):
+          server.succeed("systemctl start bitwarden-directory-connector-cli.service")
+
+          group_names = {
+              group["id"]: group["name"]
+              for group in request(f"/api/organizations/{organization}/groups", token=token)["data"]
+          }
+          members = {
+              member["email"]: [group_names[group_id] for group_id in member["groups"]]
+              for member in request(
+                  f"/api/organizations/{organization}/users?includeGroups=true", token=token
+              )["data"]
+          }
+          t.assertEqual(
+              members,
+              {owner: [], "snoopy@example.org": ["beagles"], "woodstock@example.org": []},
+          )
+
+      with subtest("Sync as a user with secrets in the keyring"):
+          client.wait_until_tty_matches("1", "login: ")
+          client.send_chars("charlie\n")
+          client.wait_until_tty_matches("1", "Password: ")
+          client.send_chars("${userPassword}\n")
+          client.wait_until_succeeds("pgrep -u charlie bash")
+          client.wait_for_unit("oo7-daemon.service", "charlie")
+
+          def connector(*args: str) -> str:
+              command = shlex.join(["bitwarden-directory-connector-cli", *args])
+              return client.succeed(f"su - charlie -c {shlex.quote(command)}")
+
+          connector("config", "server", "${vaultwardenUrl}")
+          connector("login", f"organization.{organization}", secret)
+
+          data_file = shlex.quote(connector("data-file").strip())
+          client.succeed(
+              f"jq -s add {data_file} ${settings} > /tmp/data.json",
+              f"cat /tmp/data.json > {data_file}",
+          )
+          connector("config", "directory", "0")
+          connector("config", "ldap.password", "${ldapPassword}")
+          t.assertIn("Synced 1 group(s) and 2 user(s).", connector("sync"))
+
+          data = client.succeed(f"cat {data_file}")
+          t.assertNotIn(secret, data)
+          t.assertNotIn("${ldapPassword}", data)
+    '';
+}
diff --git a/nixos/tests/bitwarden-directory-connector.nix b/nixos/tests/bitwarden-directory-connector.nix
new file mode 100644
index 000000000000..ae922ab2b174
--- /dev/null
+++ b/nixos/tests/bitwarden-directory-connector.nix
@@ -0,0 +1,50 @@
+{ pkgs, ... }:
+let
+  userPassword = "user-password";
+in
+{
+  name = "bitwarden-directory-connector";
+  meta = {
+    inherit (pkgs.bitwarden-directory-connector.meta) maintainers;
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.oo7.enable = true;
+
+      users.users.charlie = {
+        isNormalUser = true;
+        password = userPassword;
+      };
+
+      environment = {
+        systemPackages = [
+          pkgs.bitwarden-directory-connector
+          pkgs.cage
+        ];
+        variables.NIXOS_OZONE_WL = "1";
+      };
+
+      hardware.graphics.enable = true;
+      virtualisation = {
+        memorySize = 2048;
+        qemu.options = [ "-vga virtio" ];
+      };
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_until_tty_matches("1", "login: ")
+    machine.send_chars("charlie\n")
+    machine.wait_until_tty_matches("1", "Password: ")
+    machine.send_chars("${userPassword}\n")
+    machine.wait_until_succeeds("pgrep -u charlie bash")
+    machine.wait_for_unit("oo7-daemon.service", "charlie")
+
+    machine.send_chars("cage bitwarden-directory-connector\n")
+    machine.wait_for_text("Log in with an organization API key")
+    machine.screenshot("login")
+  '';
+}
diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 32ac36cc8257..850169d016ac 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -5,6 +5,7 @@
   electron,
   fetchFromGitHub,
   libsecret,
+  nixosTests,
   nodejs-slim_26,
   pkg-config,
   python3,
@@ -125,6 +126,10 @@ buildNpmPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
   ];
 
+  passthru.tests = {
+    inherit (nixosTests) bitwarden-directory-connector bitwarden-directory-connector-cli;
+  };
+
   meta = {
     description = "LDAP connector for Bitwarden";
     homepage = "https://github.com/bitwarden/directory-connector";
