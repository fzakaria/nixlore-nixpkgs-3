From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duckling: overhaul module and add test
Date: Thu, 31 Dec 2026 15:12:20 +0000
Message-ID: <609864.patch.388830434a24@nixpkgs.nixlore.dev>
In-Reply-To: <609864@nixpkgs.nixlore.dev>
References: <609864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609864/commits/388830434a24e518d8e7ab8071e5879af5c448a1
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/duckling.nix | 58 +++++++++++++++++++++---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/duckling.nix                 | 27 +++++++++++
 3 files changed, 80 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/duckling.nix

diff --git a/nixos/modules/services/misc/duckling.nix b/nixos/modules/services/misc/duckling.nix
index 777dac70b121..9500d26bf0db 100644
--- a/nixos/modules/services/misc/duckling.nix
+++ b/nixos/modules/services/misc/duckling.nix
@@ -12,6 +12,17 @@ in
     services.duckling = {
       enable = lib.mkEnableOption "duckling";
 
+      package = lib.mkPackageOption pkgs [ "haskellPackages" "duckling" ] { };
+
+      address = lib.mkOption {
+        type = lib.types.str;
+        default = "0.0.0.0";
+        example = "127.0.0.1";
+        description = ''
+          Address on which duckling will listen.
+        '';
+      };
+
       port = lib.mkOption {
         type = lib.types.port;
         default = 8080;
@@ -28,15 +39,50 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      environment = {
-        PORT = toString cfg.port;
-      };
-
       serviceConfig = {
-        ExecStart = "${pkgs.haskellPackages.duckling}/bin/duckling-example-exe --no-access-log --no-error-log";
-        Restart = "always";
+        ExecStart = lib.escapeShellArgs [
+          (lib.getExe' cfg.package "duckling-example-exe")
+          "--address"
+          cfg.address
+          "--port"
+          (toString cfg.port)
+          "--no-access-log"
+          "--no-error-log"
+        ];
+        Restart = "on-failure";
         DynamicUser = true;
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ charludo ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..9c939192dfe9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -597,6 +597,7 @@ in
   druid = handleTestOn [ "x86_64-linux" ] ./druid { };
   drupal = runTest ./drupal.nix;
   dublin-traceroute = runTest ./dublin-traceroute.nix;
+  duckling = runTest ./duckling.nix;
   dufs = runTest ./dufs.nix;
   duplicity = runTest ./duplicity.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
diff --git a/nixos/tests/duckling.nix b/nixos/tests/duckling.nix
new file mode 100644
index 000000000000..152060dfa83a
--- /dev/null
+++ b/nixos/tests/duckling.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "duckling";
+  meta.maintainers = with lib.maintainers; [ charludo ];
+
+  nodes.machine = {
+    services.duckling.enable = true;
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("duckling.service")
+    machine.wait_for_open_port(8080)
+
+    machine.succeed("curl --fail http://0.0.0.0:8080/ | grep quack")
+
+    entities = json.loads(machine.succeed(
+      "curl --fail http://0.0.0.0:8080/parse"
+      " --data-urlencode 'text=tomorrow at eight'"
+      " --data 'locale=en_GB' --data 'tz=Europe/Berlin' --data 'dims=[\"time\"]'"
+      " --data 'reftime=1798761600000'"
+    ))
+    assert len(entities) == 1, entities
+    assert entities[0]["value"]["value"] == "2027-01-02T08:00:00.000+01:00", entities
+  '';
+}
