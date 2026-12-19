From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-remote service: init
Date: Sat, 19 Dec 2026 19:39:55 +0000
Message-ID: <604770.patch.fffc51222fa4@nixpkgs.nixlore.dev>
In-Reply-To: <604770@nixpkgs.nixlore.dev>
References: <604770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604770/commits/fffc51222fa45aae749e5c30dba8a3088f11846e
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/development/bazel-remote.nix     | 131 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/bazel-remote.nix                  |  33 +++++
 4 files changed, 166 insertions(+)
 create mode 100644 nixos/modules/services/development/bazel-remote.nix
 create mode 100644 nixos/tests/bazel-remote.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..5e09da912228 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -645,6 +645,7 @@
   ./services/desktops/wlock.nix
   ./services/desktops/zeitgeist.nix
   ./services/development/athens.nix
+  ./services/development/bazel-remote.nix
   ./services/development/blackfire.nix
   ./services/development/bloop.nix
   ./services/development/corteza.nix
diff --git a/nixos/modules/services/development/bazel-remote.nix b/nixos/modules/services/development/bazel-remote.nix
new file mode 100644
index 000000000000..b871ba78d181
--- /dev/null
+++ b/nixos/modules/services/development/bazel-remote.nix
@@ -0,0 +1,131 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+# Test: ../../../../nixos/tests/bazel-remote.nix
+let
+  cfg = config.services.bazel-remote;
+in
+{
+  options.services.bazel-remote = {
+    enable = lib.mkEnableOption "bazel-remote, a remote cache for Bazel";
+
+    package = lib.mkPackageOption pkgs "bazel-remote" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "bazel-remote";
+      description = "User account under which bazel-remote runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "bazel-remote";
+      description = "Group under which bazel-remote runs.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Opens port in firewall for bazel-remote's http and gprc ports (TCP-only)";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/cache/bazel-remote";
+      description = "Directory where bazel-remote stores its cache.";
+    };
+
+    fileHandleLimit = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 40000;
+      description = "Maximum number of file handles the service can operate.";
+    };
+
+    maxSize = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 20;
+      description = "Maximum cache size in GiB.";
+    };
+
+    httpAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "HTTP listen address.";
+    };
+    httpPort = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "HTTP listen port.";
+    };
+
+    grpcAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "gRPC listen address (Buck2/Bazel connect here).";
+    };
+    grpcPort = lib.mkOption {
+      type = lib.types.port;
+      default = 9092;
+      description = "gRPC listen port (Buck2/Bazel connect here).";
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          "--zstd_implementation=cgo"
+          "--enable_endpoint_metrics"
+          "--s3.endpoint=storage.example.com"
+          "--s3.bucket=builds"
+        ]
+      '';
+      description = "Extra command-line arguments passed to bazel-remote.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+      home = cfg.dataDir;
+      createHome = true;
+    };
+
+    users.groups.${cfg.group} = { };
+
+    systemd.services.bazel-remote = {
+      description = "bazel-remote cache";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = lib.concatStringsSep " " (
+          [
+            "${cfg.package}/bin/bazel-remote"
+            "--dir ${cfg.dataDir}"
+            "--max_size ${toString cfg.maxSize}"
+            "--http_address ${cfg.httpAddress}:${toString cfg.httpPort}"
+            "--grpc_address ${cfg.grpcAddress}:${toString cfg.grpcPort}"
+          ]
+          ++ cfg.extraArgs
+        );
+        Restart = "on-failure";
+        LimitNOFILE = cfg.fileHandleLimit;
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        cfg.httpPort
+        cfg.grpcPort
+      ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 181691fd8101..f8f33979f5a3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -330,6 +330,7 @@ in
   babeld = runTest ./babeld.nix;
   bash = runTest ./bash.nix;
   bazarr = runTest ./bazarr.nix;
+  bazel-remote = runTest ./bazel-remote.nix;
   bcache = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcache.nix;
   bcachefs = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcachefs.nix;
   beanstalkd = runTest ./beanstalkd.nix;
diff --git a/nixos/tests/bazel-remote.nix b/nixos/tests/bazel-remote.nix
new file mode 100644
index 000000000000..2e3cd15f22b8
--- /dev/null
+++ b/nixos/tests/bazel-remote.nix
@@ -0,0 +1,33 @@
+{ ... }:
+
+# Module: ../../nixos/modules/services/development/bazel-remote.nix
+{
+  name = "bazel-remote";
+
+  nodes.machine = { modulesPath, ... }: {
+    imports = [ "${modulesPath}/services/development/bazel-remote.nix" ];
+
+    virtualisation.writableStore = true;
+
+    services.bazel-remote = {
+      enable = true;
+
+      maxSize = 5;
+      httpPort = 8880;
+      grpcPort = 9990;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("bazel-remote.service")
+    machine.wait_for_open_port(8880)
+    machine.wait_for_open_port(9990)
+
+    # Verify HTTP status endpoint
+    status = machine.succeed("curl -s http://localhost:8880/status")
+    assert "MaxSize" in status, f"Unexpected status: {status}"
+
+    # Verify cache directory is writable
+    machine.succeed("touch /var/cache/bazel-remote/testfile")
+  '';
+}
