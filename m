From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Copy.com debug option
Date: Fri, 15 Aug 2014 18:39:30 +0000
Message-ID: <3617.patch.5d91a86aed72@nixpkgs.nixlore.dev>
In-Reply-To: <3617@nixpkgs.nixlore.dev>
References: <3617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3617/commits/5d91a86aed72af93e3107a5ef08d302defcace11
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/copy-com.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/copy-com.nix b/nixos/modules/services/networking/copy-com.nix
index d048ced424f9..952d02ec0c78 100755
--- a/nixos/modules/services/networking/copy-com.nix
+++ b/nixos/modules/services/networking/copy-com.nix
@@ -24,7 +24,11 @@ in
         description = "The user for which copy should run.";
       };
 
-	};
+      debug = mkOption {
+        default = false;
+        description = "Output more.";
+      };
+	  };
   };
 
   config = mkIf cfg.enable {
@@ -35,7 +39,7 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.copy-com}/bin/copy_console";
+        ExecStart = "${pkgs.copy-com}/bin/copy_console ${if cfg.debug then "-consoleOutput -debugToConsole=dirwatch,path-watch,csm_path,csm -debug -console" else ""}";
         User = "${cfg.user}";
       };
 
