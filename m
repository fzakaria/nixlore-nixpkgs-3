From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] seeks module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:20 +0000
Message-ID: <18526.patch.6855451f4734@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/6855451f47342dd12c5adfb3658e0258ff7e6575
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/seeks.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/seeks.nix b/nixos/modules/services/networking/seeks.nix
index f5bc60be3457..f599c5920c00 100644
--- a/nixos/modules/services/networking/seeks.nix
+++ b/nixos/modules/services/networking/seeks.nix
@@ -20,13 +20,7 @@ in
 
     services.seeks = {
 
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = "
-          Whether to enable the Seeks server.
-        ";
-      };
+      enable = mkEnableOption "the Seeks server";
 
       confDir = mkOption {
         default = "";
