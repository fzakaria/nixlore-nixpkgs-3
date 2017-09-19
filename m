From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] icinga2: nixos service path overrides
Date: Tue, 19 Sep 2017 21:13:02 +0000
Message-ID: <29577.patch.ec6e2ead0f36@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577/commits/ec6e2ead0f36f3b976010a17eb63772560c892a6
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/icinga2.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/icinga2.nix b/nixos/modules/services/monitoring/icinga2.nix
index 4cfbde21534c..0d743bd7c8a8 100644
--- a/nixos/modules/services/monitoring/icinga2.nix
+++ b/nixos/modules/services/monitoring/icinga2.nix
@@ -5,14 +5,14 @@ with lib;
 let
   cfg = config.services.icinga2;
   environment = pkgs.writeText "icinga-env" ''
-    DAEMON=${pkgs.icinga2}/sbin/icinga2
+    DAEMON=${lib.getBin pkgs.icinga2}/sbin/icinga2
     ICINGA2_CONFIG_FILE=/etc/icinga2/icinga2.conf
-    ICINGA2_RUN_DIR=/var/run
-    ICINGA2_STATE_DIR=/var/icinga2
+    ICINGA2_RUN_DIR=/run
+    ICINGA2_STATE_DIR=/var/lib/icinga2
     ICINGA2_PID_FILE=$ICINGA2_RUN_DIR/icinga2/icinga2.pid
-    ICINGA2_ERROR_LOG=
-    ICINGA2_STARTUP_LOG=
-    ICINGA2_LOG=
+    ICINGA2_ERROR_LOG=$ICINGA2_STATE_DIR/error.log
+    ICINGA2_STARTUP_LOG=$ICINGA2_STATE_DIR/startup.log
+    ICINGA2_LOG=$ICINGA2_STATE_DIR/icinga2.log
     ICINGA2_USER=${cfg.user}
     ICINGA2_GROUP=${cfg.group}
     ICINGA2_COMMAND_GROUP=${cfg.cmdgroup}
@@ -66,11 +66,12 @@ in {
       serviceConfig = {
         Type = "forking";
         EnvironmentFile = environment;
-        ExecStart = "${pkgs.icinga2}/bin/icinga2 daemon -d";
+        ExecStart = "${pkgs.icinga2}/bin/icinga2 daemon -d -D LocalStateDir=/var/lib/icinga2";
+        ExecStartPre = "${pkgs.icinga2}/lib/icinga2/prepare-dirs ${environment}";
         ExecReload = "${pkgs.icinga2}/lib/icinga2/safe-reload ${environment}";
-        PIDFile = "/var/run/icinga2/icinga2.pid";
+        PIDFile = "/run/icinga2/icinga2.pid";
         TimeoutStartSec="30m";
-        User = cfg.user;
+        RuntimeDirectory = "icinga2";
       };
     };
   };
