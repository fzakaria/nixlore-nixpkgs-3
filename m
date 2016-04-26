From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] Have the fc-manage job always be *available* even if the timer is disabled.
Date: Tue, 26 Apr 2016 09:01:01 +0000
Message-ID: <14995.patch.ce3d03fc544a@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/ce3d03fc544ac88af6795b0880bac38a004d32ba
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/manage/default.nix | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index 5d3df8c308c7..99d64bf96ec7 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -54,6 +54,23 @@ in {
         pkgs.fcmanage
       ];
 
+      systemd.services.fc-manage = {
+        description = "Flying Circus Management Task";
+        restartIfChanged = false;
+        unitConfig.X-StopOnRemoval = false;
+        serviceConfig.Type = "oneshot";
+
+        # This configuration is stolen from NixOS' own automatic updater.
+        environment = config.nix.envVars // {
+          inherit (config.environment.sessionVariables) NIX_PATH SSL_CERT_FILE;
+          HOME = "/root";
+        };
+        script = ''
+          ${pkgs.fcmanage}/bin/fc-manage -E ${cfg.enc_path} ${cfg.agent.steps}
+          ${pkgs.fcmanage}/bin/fc-resize-root
+        '';
+      };
+
     }
 
     (mkIf config.flyingcircus.agent.enable {
@@ -75,22 +92,6 @@ in {
         };
       };
 
-      systemd.services.fc-manage = {
-        description = "Flying Circus Management Task";
-        restartIfChanged = false;
-        unitConfig.X-StopOnRemoval = false;
-        serviceConfig.Type = "oneshot";
-
-        # This configuration is stolen from NixOS' own automatic updater.
-        environment = config.nix.envVars // {
-          inherit (config.environment.sessionVariables) NIX_PATH SSL_CERT_FILE;
-          HOME = "/root";
-        };
-        script = ''
-          ${pkgs.fcmanage}/bin/fc-manage -E ${cfg.enc_path} ${cfg.agent.steps}
-          ${pkgs.fcmanage}/bin/fc-resize-root
-        '';
-      };
     })
   ];
 }
