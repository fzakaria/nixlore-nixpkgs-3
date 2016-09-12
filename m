From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] phd module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:54 +0000
Message-ID: <18526.patch.471117984915@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/471117984915e9df47a89905c82bd90b970d9e78
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/phd.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/phd.nix b/nixos/modules/services/misc/phd.nix
index e605ce5de16e..8e4633520075 100644
--- a/nixos/modules/services/misc/phd.nix
+++ b/nixos/modules/services/misc/phd.nix
@@ -16,12 +16,7 @@ in
 
     services.phd = {
 
-      enable = mkOption {
-        default = false;
-        description = "
-          Enable daemons for phabricator.
-        ";
-      };
+      enable = mkEnableOption "daemons for phabricator";
 
     };
 
