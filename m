From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Cleanup: remove newlines.
Date: Thu, 14 Aug 2014 00:23:38 +0000
Message-ID: <3583.patch.1da35629cc4c@nixpkgs.nixlore.dev>
In-Reply-To: <3583@nixpkgs.nixlore.dev>
References: <3583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3583/commits/1da35629cc4c21dcd45ea4d07df2b69325b526d3
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/thermald.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
index d197c723d558..5233794a20cc 100644
--- a/nixos/modules/services/hardware/thermald.nix
+++ b/nixos/modules/services/hardware/thermald.nix
@@ -4,37 +4,25 @@ with lib;
 
 let
   cfg = config.services.thermald;
-
 in {
-
   ###### interface
-
   options = { 
-
     services.thermald = { 
-
       enable = mkOption {
         default = false;
         description = ''
           Whether to enable thermald, the temperature management daemon.
         ''; 
       };  
-
     };  
-
   };  
 
-
   ###### implementation
-
   config = mkIf cfg.enable {
-
     systemd.services.thermald = {
       description = "Thermal Daemon Service";
       wantedBy = [ "multi-user.target" ];
       script = "exec ${pkgs.thermald}/sbin/thermald --no-daemon --dbus-enable";
     };
-
   };
-
 }
