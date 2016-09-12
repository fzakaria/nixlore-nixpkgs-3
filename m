From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] kippo module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:14 +0000
Message-ID: <18526.patch.ef228dc7b617@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/ef228dc7b617ac49f095ba2aa177ed4a9aa881e2
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kippo.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/kippo.nix b/nixos/modules/services/networking/kippo.nix
index 5f3efcd133a1..cc6a934668e6 100644
--- a/nixos/modules/services/networking/kippo.nix
+++ b/nixos/modules/services/networking/kippo.nix
@@ -14,11 +14,7 @@ in
 rec {
   options = {
     services.kippo = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''Enable the kippo honeypot ssh server.'';
-      };
+      enable = mkEnableOption "the kippo honeypot ssh server";
       port = mkOption {
         default = 2222;
         type = types.int;
