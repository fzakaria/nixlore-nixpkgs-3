From: "Wei-Ming Yang" <rick68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use mkEnableOption instead of some mkOption
Date: Wed, 19 Aug 2015 08:20:35 +0000
Message-ID: <9335.patch.bbdce3c395ab@nixpkgs.nixlore.dev>
In-Reply-To: <9335@nixpkgs.nixlore.dev>
References: <9335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9335/commits/bbdce3c395abcc81cb91df999de4951bcf6a5fcd
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/softether.nix | 32 +++----------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index 4e14142e4c21..008dadc8688e 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -15,38 +15,14 @@ in
 
     services.softether = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the SoftEther VPN services.
-        '';
-      };
+      enable = mkEnableOption "SoftEther VPN services";
 
-      vpnserver.enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Whether to enable the SoftEther VPN Server.
-          '';
-      };
+      vpnserver.enable = mkEnableOption "SoftEther VPN Server";
 
-      vpnbridge.enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Whether to enable the SoftEther VPN Bridge.
-          '';
-      };
+      vpnbridge.enable = mkEnableOption "SoftEther VPN Bridge";
 
       vpnclient = {
-        enable = mkOption {
-            type = types.bool;
-            default = false;
-            description = ''
-              Whether to enable the SoftEther VPN Client.
-            '';
-        };
+        enable = mkEnableOption "SoftEther VPN Client";
 
         up = mkOption {
           type = types.lines;
