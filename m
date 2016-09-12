From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] fail2ban module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:34 +0000
Message-ID: <18526.patch.a908a582d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/a908a582d7ed35a91e2d9b0c823e86d1569eee48
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 22e3bb0066cc..2edabc44754f 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -25,11 +25,7 @@ in
   options = {
 
     services.fail2ban = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to enable the fail2ban service.";
-      };
+      enable = mkEnableOption "the fail2ban service";
 
       daemonConfig = mkOption {
         default =
