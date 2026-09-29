From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/vernissage: add vernissage test
Date: Tue, 29 Sep 2026 16:27:23 +0000
Message-ID: <568316.patch.fbc4c8c60df7@nixpkgs.nixlore.dev>
In-Reply-To: <568316@nixpkgs.nixlore.dev>
References: <568316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568316/commits/fbc4c8c60df7803860bc28fe8c914da4710f022f
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/vernissage.nix                    | 68 +++++++++++++++++++
 pkgs/by-name/ve/vernissage-push/package.nix   |  8 ++-
 pkgs/by-name/ve/vernissage-server/package.nix |  8 ++-
 4 files changed, 83 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/vernissage.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 026496cd63ab..7962f9032fe3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1995,6 +1995,7 @@ in
   vector = import ./vector { inherit runTest; };
   velocity = runTest ./velocity.nix;
   vengi-tools = runTest ./vengi-tools.nix;
+  vernissage = runTest ./vernissage.nix;
   veroroute = runTest ./veroroute.nix;
   victorialogs = import ./victorialogs { inherit runTest; };
   victoriametrics = import ./victoriametrics { inherit runTest; };
diff --git a/nixos/tests/vernissage.nix b/nixos/tests/vernissage.nix
new file mode 100644
index 000000000000..4654e0b82f38
--- /dev/null
+++ b/nixos/tests/vernissage.nix
@@ -0,0 +1,68 @@
+{ pkgs, ... }:
+let
+  forwardedPort = 8181;
+  internalPort = 8080;
+in
+{
+  name = "vernissage";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      Cameo007
+    ];
+  };
+
+  nodes.machine = {
+    virtualisation.forwardPorts = [
+      {
+        host.port = forwardedPort;
+        guest.port = internalPort;
+      }
+    ];
+    networking.firewall.allowedTCPPorts = [ internalPort ];
+
+    services.vernissage = {
+      api = {
+        enable = true;
+        settings = {
+          baseAddress = "http://localhost";
+          queueUrl = "redis://127.0.0.1:6379";
+        };
+      };
+      push = {
+        enable = true;
+        vpushKeyFile = toString (
+          pkgs.writeText "vernissage-push-key" ''
+            abc
+          ''
+        );
+      };
+    };
+    services.redis.servers.vernissage = {
+      enable = true;
+      port = 6379;
+    };
+  };
+
+  extraPythonPackages = p: [
+    p.requests
+  ];
+
+  testScript = ''
+    import requests, json
+
+    machine.wait_for_unit("vernissage-server")
+    machine.wait_for_unit("vernissage-push")
+    machine.wait_for_open_port(${toString internalPort})
+    machine.wait_for_open_port(3000)
+
+    access_token = requests.post("http://localhost:${toString forwardedPort}/api/v1/account/login", headers = {"Content-Type": "application/json"}, data = "{\"userNameOrEmail\": \"admin\", \"password\": \"admin\"}").json()["accessToken"]
+    settings = requests.get("http://localhost:${toString forwardedPort}/api/v1/settings", headers = {"Authorization": f"Bearer {access_token}"}).json()
+    settings["webPushEndpoint"] = "http://localhost:3000"
+
+    updated_settings = requests.put("http://localhost:${toString forwardedPort}/api/v1/settings", headers = {"Content-Type": "application/json", "Authorization": f"Bearer {access_token}"}, data = json.dumps(settings))
+    assert updated_settings.status_code == 200, "Could not register push service at server"
+
+    status = json.loads(machine.succeed("curl -f http://localhost:8080/api/v1/health"))
+    assert status["isDatabaseHealthy"] and status["isQueueHealthy"] and status["isStorageHealthy"] and status["isWebPushHealthy"], "The unit is not healthy"
+  '';
+}
diff --git a/pkgs/by-name/ve/vernissage-push/package.nix b/pkgs/by-name/ve/vernissage-push/package.nix
index 5e8640c7d5e5..e3d7e69aa35d 100644
--- a/pkgs/by-name/ve/vernissage-push/package.nix
+++ b/pkgs/by-name/ve/vernissage-push/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nodejs,
   nix-update-script,
+  nixosTests,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "vernissage-push";
@@ -35,7 +36,12 @@ buildNpmPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) vernissage;
+    };
+  };
 
   meta = {
     description = "Vernissage push service";
diff --git a/pkgs/by-name/ve/vernissage-server/package.nix b/pkgs/by-name/ve/vernissage-server/package.nix
index 54e8bab3e5ed..0cefb6b8e277 100644
--- a/pkgs/by-name/ve/vernissage-server/package.nix
+++ b/pkgs/by-name/ve/vernissage-server/package.nix
@@ -12,6 +12,7 @@
   zlib,
   libpng,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -89,7 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) vernissage;
+    };
+  };
 
   meta = {
     description = "Vernissage API server";
