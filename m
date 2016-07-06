From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] gnustep: fix gdomap service
Date: Wed, 06 Jul 2016 20:14:13 +0000
Message-ID: <16762.patch.f54171505725@nixpkgs.nixlore.dev>
In-Reply-To: <16762@nixpkgs.nixlore.dev>
References: <16762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16762/commits/f54171505725c6805023d44195e9d11d2c7bbc03
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets rid of the rest of the pidfile stuff and makes gdomap just act
like a normal systemd process. Also reword "enable" option.
---
 nixos/modules/services/networking/gdomap.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/gdomap.nix b/nixos/modules/services/networking/gdomap.nix
index 7f2d2159b481..b3fd91d037fa 100644
--- a/nixos/modules/services/networking/gdomap.nix
+++ b/nixos/modules/services/networking/gdomap.nix
@@ -11,8 +11,8 @@ in
   #
   options = {
     services.gdomap = {
-      enable = mkEnableOption "Whether to enable gdomap, the GNUstep distributed objects daemon";
-    };
+      enable = mkEnableOption "GNUstep Distributed Objects name server";
+   };
   };
 
   #
@@ -26,16 +26,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       path  = [ pkgs.gnustep.base ];
-      serviceConfig = {
-        PIDFile = cfg.pidfile;
-        ExecStart = "@${pkgs.gnustep.base}/bin/gdomap"
-	  + " -d -p"
-	  + " -I ${cfg.pidfile}";
-	Restart = "always";
-	RestartSec = 2;
-	TimeoutStartSec = "30";
-	Type = "forking";
-      };
+      serviceConfig.ExecStart = "${pkgs.gnustep.base}/bin/gdomap -f";
     };
   };
 }
