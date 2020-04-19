From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Adress review comments
Date: Sun, 19 Apr 2020 20:28:40 +0000
Message-ID: <85581.patch.18cd144d6997@nixpkgs.nixlore.dev>
In-Reply-To: <85581@nixpkgs.nixlore.dev>
References: <85581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85581/commits/18cd144d6997449e5ccbd03cdbaebed450c62ceb
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/npm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/npm.nix b/nixos/modules/programs/npm.nix
index 52810f526cd3..84477b40fbaf 100644
--- a/nixos/modules/programs/npm.nix
+++ b/nixos/modules/programs/npm.nix
@@ -14,10 +14,10 @@ in
       enable = mkEnableOption "<command>npm</command> global config";
 
       package = mkOption {
-        type = types.path or null;
+        type = types.package;
         description = "The npm package version / flavor to use";
-        default = if hasAttr "npm" pkgs.nodePackages then pkgs.nodePackages.npm else null;
-        example = literalExample "pkgs.nodePackages_13_x.npm";
+        default = pkgs.nodejs;
+        example = literalExample "pkgs.nodePackages_13_x";
       };
 
       npmrc = mkOption {
