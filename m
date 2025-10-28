From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests/authentik: init tests
Date: Tue, 28 Oct 2025 16:37:07 +0000
Message-ID: <456491.patch.d96ec782ec20@nixpkgs.nixlore.dev>
In-Reply-To: <456491@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491/commits/d96ec782ec2046712ec8d89d2342e1f8a2d8d974
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/authentik.nix             | 99 +++++++++++++++++++++++++++
 pkgs/by-name/au/authentik/package.nix |  2 +
 3 files changed, 102 insertions(+)
 create mode 100644 nixos/tests/authentik.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e2249d8211a6..48d779377d81 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,6 +312,7 @@ in
   aurral = runTest ./aurral.nix;
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
+  authentik = runTest ./authentik.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
   autobrr = runTest ./autobrr.nix;
   autofs = runTest ./autofs.nix;
diff --git a/nixos/tests/authentik.nix b/nixos/tests/authentik.nix
new file mode 100644
index 000000000000..322b696b396f
--- /dev/null
+++ b/nixos/tests/authentik.nix
@@ -0,0 +1,99 @@
+{ ... }:
+{
+  name = "authentik-nixos";
+
+  nodes.machine =
+    { lib, pkgs, ... }:
+    let
+      secretsFile = pkgs.writeText "authentik-secret-env" ''
+        VERY_SENSITIVE_SECRET
+      '';
+    in
+    {
+      # These tests need a little more juice
+      virtualisation = {
+        cores = 2;
+        memorySize = 2048;
+      };
+
+      environment.systemPackages = [
+        pkgs.jq
+        pkgs.openldap
+      ];
+
+      services.authentik = {
+        enable = true;
+        secretFiles = {
+          AUTHENTIK_SECRET_KEY = toString secretsFile;
+        };
+        outposts.ldap = {
+          enable = true;
+          environment = {
+            AUTHENTIK_HOST = "http://localhost:9000";
+            AUTHENTIK_INSECURE = "true";
+          };
+          secretFiles.AUTHENTIK_TOKEN = "/var/lib/authentik/token";
+        };
+        environment = {
+          AUTHENTIK_BOOTSTRAP_PASSWORD = "admin";
+          AUTHENTIK_BOOTSTRAP_TOKEN = "mysecrettoken";
+          AUTHENTIK_BOOTSTRAP_EMAIL = "admin@example.com";
+        };
+      };
+
+      systemd.services.authentik-ldap-outpost = {
+        wantedBy = lib.mkForce [ ];
+        serviceConfig.RuntimeDirectory = "authentik";
+      };
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("authentik-server.service")
+    machine.wait_for_unit("authentik-worker.service")
+
+    machine.wait_for_open_port(9000)
+
+    getcmd = "curl -s -H 'Authorization: Bearer mysecrettoken' -H 'Accept: application/json' "
+    postcmd = getcmd + "-H 'Content-Type: application/json' -X POST "
+
+    def get_flow(slug):
+      return json.loads(machine.wait_until_succeeds(getcmd + "http://localhost:9000/api/v3/flows/instances/ | jq -e '.results.[] | select(.slug == \"" + slug + "\")'", timeout=30*60))
+
+    auth_flow = get_flow("default-authentication-flow")
+    invalid_flow = get_flow("default-invalidation-flow")
+
+    data = {
+      'name': 'ldap',
+      'authorization_flow': auth_flow['pk'],
+      'invalidation_flow': invalid_flow['pk']
+    }
+    ldap_provider = json.loads(machine.succeed(postcmd + "--data '" + json.dumps(data) + "' http://localhost:9000/api/v3/providers/ldap/"))
+
+    data = {
+      'name': 'ldap',
+      'slug': 'ldap',
+      'provider': ldap_provider['pk']
+    }
+    machine.succeed(postcmd + "--data '" + json.dumps(data) + "' http://localhost:9000/api/v3/core/applications/")
+
+    data = {
+      'name': 'ldap',
+      'type': 'ldap',
+      'providers': [ldap_provider['pk']],
+      'config': {}
+    }
+    ldap_outpost = json.loads(machine.succeed(postcmd + "--data '" + json.dumps(data) + "' http://localhost:9000/api/v3/outposts/instances/"))
+
+    ldap_token = json.loads(machine.succeed(getcmd + " http://localhost:9000/api/v3/core/tokens/" + ldap_outpost['token_identifier'] + "/view_key/"))['key']
+
+    machine.succeed("mkdir -p /var/lib/authentik")
+    machine.succeed("echo '" + ldap_token + "' > /var/lib/authentik/token")
+
+    machine.systemctl("start authentik-ldap-outpost")
+    machine.wait_for_open_port(3389)
+
+    machine.succeed("ldapsearch -x -H ldap://localhost:3389 -D 'cn=akadmin,ou=users,dc=ldap,dc=goauthentik,dc=io' -w admin -b 'dc=ldap,dc=goauthentik,dc=io' '(objectClass=user)'")
+  '';
+}
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 9a5b09289e35..2d4279067d32 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   callPackages,
+  nixosTests,
   clangStdenv,
   cmake,
   fetchFromGitHub,
@@ -609,6 +610,7 @@ stdenvNoCC.mkDerivation {
       apiGoVendorHook
       cargoHash
       ;
+    tests = nixosTests.authentik;
     outposts = callPackages ./outposts.nix {
       inherit (proxy) vendorHash;
       inherit apiGoVendorHook;
