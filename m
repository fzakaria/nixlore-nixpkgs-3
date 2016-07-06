From: "Artyom Shalkhakov" <artyom.shalkhakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] gnustep: fix gdnc, gdomap
Date: Wed, 06 Jul 2016 20:14:05 +0000
Message-ID: <16762.patch.697982b91bfd@nixpkgs.nixlore.dev>
In-Reply-To: <16762@nixpkgs.nixlore.dev>
References: <16762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16762/commits/697982b91bfdce68758d79ce01b0fa1b444105ef
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both gdnc and gdomap seem to work.
---
 nixos/modules/services/networking/gdomap.nix | 19 ++++++++-----------
 nixos/modules/services/x11/gdnc.nix          |  5 ++---
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/gdomap.nix b/nixos/modules/services/networking/gdomap.nix
index da78810f6b21..7b5ba4fcf100 100644
--- a/nixos/modules/services/networking/gdomap.nix
+++ b/nixos/modules/services/networking/gdomap.nix
@@ -4,7 +4,6 @@ with lib;
 
 let
   cfg = config.services.gdomap;
-  pidFile = "${cfg.pidDir}/gdomap.pid";
 in
 {
   #
@@ -20,9 +19,11 @@ in
 	  Note that gdomap runs as root.
         ";
       };
-      pidDir = mkOption {
-        default = "/var/run/gdomap";
-	description = "Location of the file which stores the PID of gdomap";
+
+      pidfile = mkOption {
+        type = types.path;
+        default = "/tmp/gdomap.pid";
+	description = "Location of the pid file for gdomap daemon";
       };
     };
   };
@@ -37,15 +38,11 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       path  = [ pkgs.gnustep_base ];
-      preStart = ''
-        mkdir -m 0700 -p ${cfg.pidDir}
-	chown -R nobody:nobody ${cfg.pidDir}
-      '';
       serviceConfig = {
+        PIDFile = cfg.pidfile;
         ExecStart = "@${pkgs.gnustep_base}/bin/gdomap"
 	  + " -d -p"
-	  + " -I ${pidFile}";
-#	  + " -j ${cfg.pidDir}";
+	  + " -I ${cfg.pidfile}";
 	Restart = "always";
 	RestartSec = 2;
 	TimeoutStartSec = "30";
@@ -53,4 +50,4 @@ in
       };
     };
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/services/x11/gdnc.nix b/nixos/modules/services/x11/gdnc.nix
index 87f34972df2f..dc17374191bd 100644
--- a/nixos/modules/services/x11/gdnc.nix
+++ b/nixos/modules/services/x11/gdnc.nix
@@ -24,12 +24,11 @@ in {
       requires = [ "gdomap.service" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = ''${pkgs.gnustep_base}/bin/gdnc --verbose'';
+        ExecStart = ''${pkgs.gnustep_base}/bin/gdnc -f'';
         Restart = "always";
 	RestartSec = 10;
 	TimeoutStartSec = "30";
-	Type = "simple";
       };
     };
   };
-}
\ No newline at end of file
+}
