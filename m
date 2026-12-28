From: "Gil Rodrigues" <g@gildrb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/beszel-hub: support data directories outside /var/lib
Date: Mon, 28 Dec 2026 12:26:29 +0000
Message-ID: <608449.patch.1a92b8f02ec1@nixpkgs.nixlore.dev>
In-Reply-To: <608449@nixpkgs.nixlore.dev>
References: <608449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608449/commits/1a92b8f02ec1a0456ed998ded0eb42eca1b9beff
X-GitHub-Login: gildrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (OpenAI GPT-6.3 Astra)
---
 .../services/monitoring/beszel-hub.nix        | 26 +++++++++++++++----
 nixos/tests/beszel.nix                        |  8 ++++++
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
index 920aaa37ddea..3497f2efe9fa 100644
--- a/nixos/modules/services/monitoring/beszel-hub.nix
+++ b/nixos/modules/services/monitoring/beszel-hub.nix
@@ -6,6 +6,8 @@
 }:
 let
   cfg = config.services.beszel.hub;
+  dataDir = toString cfg.dataDir;
+  useStateDirectory = dirOf dataDir == "/var/lib";
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -60,6 +62,20 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    users.users.beszel-hub = lib.mkIf (!useStateDirectory) {
+      isSystemUser = true;
+      group = "beszel-hub";
+    };
+    users.groups.beszel-hub = lib.mkIf (!useStateDirectory) { };
+
+    systemd.tmpfiles.settings.beszel-hub = lib.mkIf (!useStateDirectory) {
+      ${dataDir}.d = {
+        mode = ":0700";
+        user = ":beszel-hub";
+        group = ":beszel-hub";
+      };
+    };
+
     systemd.services.beszel-hub = {
       description = "Beszel Server Monitoring Web App";
 
@@ -78,12 +94,12 @@ in
         '';
 
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        WorkingDirectory = cfg.dataDir;
-        StateDirectory = baseNameOf cfg.dataDir;
-        RuntimeDirectory = baseNameOf cfg.dataDir;
-        ReadWritePaths = cfg.dataDir;
+        WorkingDirectory = dataDir;
+        StateDirectory = lib.mkIf useStateDirectory (baseNameOf dataDir);
+        RuntimeDirectory = if useStateDirectory then baseNameOf dataDir else "beszel-hub";
+        ReadWritePaths = dataDir;
 
-        DynamicUser = true;
+        DynamicUser = useStateDirectory;
         User = "beszel-hub";
         LockPersonality = true;
         NoNewPrivileges = true;
diff --git a/nixos/tests/beszel.nix b/nixos/tests/beszel.nix
index 0fcd78f7043b..c09a6ca3478f 100644
--- a/nixos/tests/beszel.nix
+++ b/nixos/tests/beszel.nix
@@ -24,6 +24,8 @@
           host = "10.0.0.1";
         };
 
+        specialisation.custom-data-dir.configuration.services.beszel.hub.dataDir = "/srv/monitoring/hub";
+
         networking.firewall.allowedTCPPorts = [
           config.services.beszel.hub.port
         ];
@@ -203,5 +205,11 @@
         skipped = agentHost.succeed("cat ${gpuUnit "gpu-skipped"}")
         assert "PrivateDevices=true" in skipped, skipped
         assert "intel-gpu-tools" not in skipped, skipped
+
+      with subtest("Hub stores data outside /var/lib"):
+        hubHost.succeed("/run/current-system/specialisation/custom-data-dir/bin/switch-to-configuration test")
+        hubHost.wait_for_unit("beszel-hub.service")
+        hubHost.wait_for_open_port(${toString hubCfg.port}, "${toString hubCfg.host}")
+        hubHost.succeed("test -s /srv/monitoring/hub/beszel_data/data.db", "test ! -e /var/lib/hub")
     '';
 }
