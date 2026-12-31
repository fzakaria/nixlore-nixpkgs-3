From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/tests/zitadel: init
Date: Thu, 31 Dec 2026 20:53:48 +0000
Message-ID: <609953.patch.b2e408ff5cd5@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/b2e408ff5cd53e1329575bdbca8805620fdd3911
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/zitadel.nix                   | 101 ++++++++++++++++++++++
 pkgs/by-name/zi/zitadel-login/package.nix |   8 ++
 pkgs/by-name/zi/zitadel/package.nix       |   4 +
 4 files changed, 114 insertions(+)
 create mode 100644 nixos/tests/zitadel.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..5da2f2c9f593 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2124,6 +2124,7 @@ in
   zfs = import ./zfs.nix { inherit system pkgs runTest; };
   zigbee2mqtt = runTest ./zigbee2mqtt.nix;
   zipline = runTest ./zipline.nix;
+  zitadel = runTest ./zitadel.nix;
   zoneminder = runTest ./zoneminder.nix;
   zookeeper = runTest ./zookeeper.nix;
   zoom-us = import ./zoom-us { inherit runTest; };
diff --git a/nixos/tests/zitadel.nix b/nixos/tests/zitadel.nix
new file mode 100644
index 000000000000..ed550f6f3348
--- /dev/null
+++ b/nixos/tests/zitadel.nix
@@ -0,0 +1,101 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "zitadel";
+  meta.maintainers = with lib.maintainers; [ fraggerfox ];
+
+  nodes.machine = {
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ "zitadel" ];
+      ensureUsers = [
+        {
+          name = "zitadel";
+          ensureDBOwnership = true;
+          ensureClauses = {
+            createdb = true;
+            createrole = true;
+          };
+        }
+      ];
+    };
+
+    services.zitadel = {
+      enable = true;
+      masterKeyFile = pkgs.writeText "zitadel-master-key" "MasterkeyNeedsToHave32Characters";
+      tlsMode = "disabled";
+      settings = {
+        ExternalDomain = "localhost";
+        ExternalPort = 8080;
+        ExternalSecure = false;
+        Database.postgres = {
+          Host = "/run/postgresql";
+          Port = 5432;
+          Database = "zitadel";
+          User = {
+            Username = "zitadel";
+            Password = "";
+            SSL.Mode = "disable";
+          };
+          Admin = {
+            ExistingDatabase = "zitadel";
+            Username = "zitadel";
+            Password = "";
+            SSL.Mode = "disable";
+          };
+        };
+      };
+      login.enable = true;
+    };
+
+    systemd.services.zitadel = {
+      after = [ "postgresql.target" ];
+      requires = [ "postgresql.target" ];
+    };
+
+    # The setup of a new instance and the login application together need
+    # more than the default.
+    virtualisation.memorySize = 2048;
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("postgresql.target")
+    machine.wait_for_unit("zitadel.service")
+    machine.wait_for_open_port(8080)
+    machine.wait_until_succeeds("curl -sf http://localhost:8080/debug/healthz", timeout=300)
+
+    with subtest("OIDC discovery names the configured issuer"):
+        discovery = json.loads(
+            machine.succeed("curl -sf http://localhost:8080/.well-known/openid-configuration")
+        )
+        assert discovery["issuer"] == "http://localhost:8080", discovery["issuer"]
+
+    with subtest("the console is served"):
+        environment = json.loads(
+            machine.succeed("curl -sf http://localhost:8080/ui/console/assets/environment.json")
+        )
+        assert environment["issuer"] == "http://localhost:8080", environment
+
+    with subtest("the login application reaches the API with its token"):
+        machine.wait_for_unit("zitadel-login.service")
+        machine.wait_for_open_port(3000)
+        machine.succeed("curl -sf http://localhost:3000/ui/v2/login/healthy")
+        # "ready" answers 200 only once the application has talked to the API.
+        machine.wait_until_succeeds("curl -sf http://localhost:3000/ui/v2/login/ready", timeout=120)
+        machine.succeed("curl -sf http://localhost:3000/ui/v2/login/loginname")
+
+    with subtest("a new instance sends logins to Login V2"):
+        location = machine.succeed(
+            "curl -s -o /dev/null -w '%{redirect_url}' --get http://localhost:8080/oauth/v2/authorize"
+            f" --data-urlencode client_id={environment['clientid']}"
+            " --data-urlencode redirect_uri=http://localhost:8080/ui/console/auth/callback"
+            " --data-urlencode response_type=code"
+            " --data-urlencode scope=openid"
+            " --data-urlencode code_challenge=E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM"
+            " --data-urlencode code_challenge_method=S256"
+        )
+        assert "/ui/v2/login/login?authRequest=" in location, location
+  '';
+}
diff --git a/pkgs/by-name/zi/zitadel-login/package.nix b/pkgs/by-name/zi/zitadel-login/package.nix
index cfa6f513aa3a..994d55e467af 100644
--- a/pkgs/by-name/zi/zitadel-login/package.nix
+++ b/pkgs/by-name/zi/zitadel-login/package.nix
@@ -5,6 +5,7 @@
 
   lato,
   makeBinaryWrapper,
+  nixosTests,
   nodejs,
   pnpm_10,
   pnpmConfigHook,
@@ -21,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "zitadel-login";
   inherit (zitadel) version src;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   pnpmWorkspaces = [ "@zitadel/login..." ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -89,6 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) zitadel;
+  };
+
   meta = {
     description = "Login application (Login V2) of the ZITADEL identity and access management platform";
     homepage = "https://zitadel.com/";
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index e7bce36bc18b..45747e54a1c5 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -8,6 +8,7 @@
   buf,
   cacert,
   grpc-gateway,
+  nixosTests,
   protoc-gen-connect-go,
   protoc-gen-es,
   protoc-gen-go,
@@ -183,6 +184,9 @@ buildGoModule rec {
   doInstallCheck = true;
 
   passthru = {
+    tests = {
+      inherit (nixosTests) zitadel;
+    };
     inherit protobufGeneratedEs;
     console = callPackage (import ./console.nix {
       inherit
