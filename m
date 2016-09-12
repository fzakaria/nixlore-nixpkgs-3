From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] spiped module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:21 +0000
Message-ID: <18526.patch.1ebba70280ac@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/1ebba70280ac8eebe18610e7f58bdf523c3591b0
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/spiped.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/spiped.nix b/nixos/modules/services/networking/spiped.nix
index 005d7182351a..a00c9998d4c9 100644
--- a/nixos/modules/services/networking/spiped.nix
+++ b/nixos/modules/services/networking/spiped.nix
@@ -8,11 +8,7 @@ in
 {
   options = {
     services.spiped = {
-      enable = mkOption {
-        type        = types.bool;
-        default     = false;
-        description = "Enable the spiped service module.";
-      };
+      enable = mkEnableOption "the spiped service module";
 
       config = mkOption {
         type = types.attrsOf (types.submodule (
