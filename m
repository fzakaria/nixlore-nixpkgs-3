From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] thinkfan module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:33 +0000
Message-ID: <18526.patch.e4d387b4c2c9@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/e4d387b4c2c91546f54a8c397b416616ff293a05
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/thinkfan.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
index 018e82e58a3d..f845efe20575 100644
--- a/nixos/modules/services/hardware/thinkfan.nix
+++ b/nixos/modules/services/hardware/thinkfan.nix
@@ -52,12 +52,7 @@ in {
 
     services.thinkfan = {
 
-      enable = mkOption {
-        default = false;
-        description = ''
-          Whether to enable thinkfan, fan controller for ibm/lenovo thinkpads.
-        '';
-      };
+      enable = mkEnableOption "thinkfan, fan controller for ibm/lenovo thinkpads";
 
       sensor = mkOption {
         default = "/proc/acpi/ibm/thermal";
