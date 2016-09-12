From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] tftpd module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:22 +0000
Message-ID: <18526.patch.d86c2f0ea027@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/d86c2f0ea027e3c3baab7577bee87a0da68f6c7c
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tftpd.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/tftpd.nix b/nixos/modules/services/networking/tftpd.nix
index 9b3cc6b8ec4f..098401c1f567 100644
--- a/nixos/modules/services/networking/tftpd.nix
+++ b/nixos/modules/services/networking/tftpd.nix
@@ -8,13 +8,7 @@ with lib;
 
   options = {
 
-    services.tftpd.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether to enable tftpd, a Trivial File Transfer Protocol server.
-      '';
-    };
+    services.tftpd.enable = mkEnableOption "tftpd, a Trivial File Transfer Protocol server";
 
     services.tftpd.path = mkOption {
       type = types.path;
