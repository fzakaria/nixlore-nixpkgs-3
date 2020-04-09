From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/k3s: simplify config expression
Date: Thu, 09 Apr 2020 07:55:29 +0000
Message-ID: <84783.patch.15e8de981739@nixpkgs.nixlore.dev>
In-Reply-To: <84783@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783/commits/15e8de981739f4f8983c7a8f74b3ab0a9b31e05d
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/cluster/k3s/default.nix  | 102 +++++++++---------
 1 file changed, 49 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 5ef5220e33b8..2b0432059f54 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -9,6 +9,15 @@ in
   options.services.k3s = {
     enable = mkEnableOption "k3s";
 
+    package = mkOption {
+      type = types.package;
+      default = pkgs.k3s;
+      defaultText = "pkgs.k3s";
+      example = literalExample "pkgs.k3s";
+      description = ''
+      '';
+    };
+
     role = mkOption {
       description = ''
         Whether k3s should run as a server or agent.
@@ -22,8 +31,8 @@ in
       type = types.str;
       description = "The k3s server to connect to. This option only makes sense for an agent.";
       example = "https://10.0.0.10:6443";
-      default = "";
     };
+
     token = mkOption {
       type = types.str;
       description = "The k3s token to use when connecting to the server. This option only makes sense for an agent.";
@@ -38,7 +47,7 @@ in
     extraFlags = mkOption {
       description = "Extra flags to pass to the k3s command.";
       default = "";
-      example = "--no-deplooy traefik --cluster-cidr 10.24.0.0/16";
+      example = "--no-deploy traefik --cluster-cidr 10.24.0.0/16";
     };
 
     disableAgent = mkOption {
@@ -49,56 +58,43 @@ in
   };
 
   # implementation
-  config = mkMerge [
-    (
-      mkIf (cfg.role == "server") {
-        services.k3s.serverAddr = "";
-        services.k3s.token = "";
-      }
-    )
-    (
-      mkIf cfg.docker {
-        virtualisation.docker = {
-          enable = mkDefault true;
-        };
-      }
-    )
-    (
-      mkIf cfg.enable {
-        systemd.services.k3s = let
-          flags = concatStrings (
-            intersperse " " (
-              remove "" [
-                (if cfg.docker then "--docker" else "")
-                (if (cfg.serverAddr != "") then "--server ${cfg.serverAddr}" else "")
-                (if (cfg.token != "") then "--token ${cfg.token}" else "")
-                (if cfg.disableAgent then "--disable-agent" else "")
-                cfg.extraFlags
-              ]
-            )
-          );
-        in
-          {
-            description = "k3s service";
-            after = if cfg.docker then [ "docker.service" ] else [];
-            wantedBy = [ "multi-user.target" ];
-            serviceConfig = {
-              # Taken from https://github.com/rancher/k3s/blob/v1.17.4+k3s1/contrib/ansible/roles/k3s/node/templates/k3s.service.j2
-              Type = "notify";
-              KillMode = "process";
-              Delegate = "yes";
-              LimitNOFILE = "infinity";
-              LimitNPROC = "infinity";
-              LimitCORE = "infinity";
-              TasksMax = "infinity";
-              Restart = "always";
-              RestartSec = "5s";
-              ExecStart = "${pkgs.k3s}/bin/k3s ${cfg.role} ${flags}";
-            };
-          };
 
-        environment.systemPackages = [ pkgs.k3s ] ++ (if cfg.docker then [ pkgs.docker ] else []);
-      }
-    )
-  ];
+  config = mkIf cfg.enable {
+    virtualisation.docker = mkIf cfg.docker {
+      enable = mkDefault true;
+    };
+
+    services.k3s = mkIf (cfg.role == "server") {
+      serverAddr = "";
+      token = "";
+    };
+
+    systemd.services.k3s = {
+      description = "k3s service";
+      after = mkIf cfg.docker [ "docker.service" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        # Taken from https://github.com/rancher/k3s/blob/v1.17.4+k3s1/contrib/ansible/roles/k3s/node/templates/k3s.service.j2
+        Type = "notify";
+        KillMode = "process";
+        Delegate = "yes";
+        LimitNOFILE = "infinity";
+        LimitNPROC = "infinity";
+        LimitCORE = "infinity";
+        TasksMax = "infinity";
+        Restart = "always";
+        RestartSec = "5s";
+        ExecStart = concatStringsSep " \\\n " (
+          [
+            "${cfg.package}/bin/k3s ${cfg.role}"
+          ] ++ (optional cfg.docker "--docker")
+          ++ (optional cfg.disableAgent "--disable-agent")
+          ++ (optional (cfg.role == "agent") "--server ${cfg.serverAddr} --token ${cfg.token}")
+          ++ [ cfg.extraFlags ]
+        );
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+  };
 }
