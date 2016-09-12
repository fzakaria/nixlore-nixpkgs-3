From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] atftpd module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:09 +0000
Message-ID: <18526.patch.20616e3ab7ac@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/20616e3ab7acae1240f3cee411352af47ffcc686
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/atftpd.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/atftpd.nix b/nixos/modules/services/networking/atftpd.nix
index d875ddc63528..1b269c35cbd5 100644
--- a/nixos/modules/services/networking/atftpd.nix
+++ b/nixos/modules/services/networking/atftpd.nix
@@ -16,13 +16,7 @@ in
 
     services.atftpd = {
 
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Whenever to enable the atftpd TFTP server.
-        '';
-      };
+      enable = mkEnableOption "the atftpd TFTP server";
 
       root = mkOption {
         default = "/var/empty";
