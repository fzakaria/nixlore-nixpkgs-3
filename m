From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:07:56 +0000
Message-ID: <12672.patch.adf738311fe2@nixpkgs.nixlore.dev>
In-Reply-To: <12672@nixpkgs.nixlore.dev>
References: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672/commits/adf738311fe2f4a5cde2dea94887c2c6e2931e8e
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 nixos/modules/services/ttys/kmscon.nix    | 2 ++
 nixos/modules/services/x11/xserver.nix    | 2 ++
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index be6662decea6..a261f5e52480 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -11,7 +11,7 @@ with lib;
       fontconfig = {
         enable = mkOption {
           type = types.bool;
-          default = true;
+          default = false;
           description = ''
             If enabled, a Fontconfig configuration file will be built
             pointing to a set of default fonts.  If you don't care about
diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index ba25f9128445..fb6b37adf048 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -84,5 +84,7 @@ in {
     '';
 
     hardware.opengl.enable = mkIf cfg.hwRender true;
+
+    fonts.fontconfig.enable = true;
   };
 }
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 68745ba8197a..856e9fced0b9 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -651,6 +651,8 @@ in
         ${xrandrMonitorSections}
       '';
 
+    fonts.fontconfig.enable = true;
+
   };
 
 }
