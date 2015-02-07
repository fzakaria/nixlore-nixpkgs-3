From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane: Fix evaluation on ARM. The sane package will be evaluated even if the sane service is disabled, because it is used in the default value of the configDir option. This breaks NixOS evaluation on ARM in the default configuration, due to an assertion error in the sane package. Fix it by setting the default configDir to an empty string and later turning an empty string to what used to be the default.
Date: Sat, 07 Feb 2015 14:40:55 +0000
Message-ID: <6216.patch.2051715b08fa@nixpkgs.nixlore.dev>
In-Reply-To: <6216@nixpkgs.nixlore.dev>
References: <6216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6216/commits/2051715b08faab3867d2e840aacb67b0545d07b5
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 3bf765c6f991..8cf960d76a82 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -36,8 +36,8 @@ in
 
     hardware.sane.configDir = mkOption {
       type = types.string;
-      default = "${saneConfig}/etc/sane.d";
-      description = "The value of SANE_CONFIG_DIR.";
+      default = "";
+      description = "Override the value of SANE_CONFIG_DIR.";
     };
 
   };
@@ -45,17 +45,21 @@ in
 
   ###### implementation
 
-  config = mkIf config.hardware.sane.enable {
+  config = mkIf config.hardware.sane.enable (let
+    effectiveConfigDir = if config.hardware.sane.configDir != "" then
+      config.hardware.sane.configDir else
+      "${saneConfig}/etc/sane.d";
+  in {
 
     environment.systemPackages = backends;
     environment.sessionVariables = {
-      SANE_CONFIG_DIR = config.hardware.sane.configDir;
+      SANE_CONFIG_DIR = effectiveConfigDir;
       LD_LIBRARY_PATH = [ "${saneConfig}/lib/sane" ];
     };
     services.udev.packages = backends;
 
     users.extraGroups."scanner".gid = config.ids.gids.scanner;
 
-  };
+  });
 
 }
