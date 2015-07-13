From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] heyefi service: use mkEnableOption
Date: Mon, 13 Jul 2015 13:59:38 +0000
Message-ID: <8799.patch.d11edff86088@nixpkgs.nixlore.dev>
In-Reply-To: <8799@nixpkgs.nixlore.dev>
References: <8799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8799/commits/d11edff86088569e82d3947227cae96790438494
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/heyefi.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/heyefi.nix b/nixos/modules/services/networking/heyefi.nix
index 741851a8ff47..0f55c1a5b8f6 100644
--- a/nixos/modules/services/networking/heyefi.nix
+++ b/nixos/modules/services/networking/heyefi.nix
@@ -15,6 +15,8 @@ in
 
     services.heyefi = {
 
+      enable = mkEnableOption "heyefi";
+
       cardMacaddress = mkOption {
         default = "";
         description = ''
@@ -36,13 +38,6 @@ in
           '';
       };
 
-      enable = mkOption {
-        default = false;
-        description = ''
-          Enable heyefi, an Eye-Fi upload server.
-        '';
-      };
-
       user = mkOption {
         default = "root";
         description = ''
