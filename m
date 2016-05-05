From: "Mirzhan Irkegulov" <sindikat@mail36.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update docs for services.dictd.* config options
Date: Thu, 05 May 2016 19:11:52 +0000
Message-ID: <15243.patch.0d28a8a50167@nixpkgs.nixlore.dev>
In-Reply-To: <15243@nixpkgs.nixlore.dev>
References: <15243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15243/commits/0d28a8a50167dbdf739fbfd12de7b65df8a16564
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added types for both options and an example for services.dictd.DBs
---
 nixos/modules/services/misc/dictd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dictd.nix b/nixos/modules/services/misc/dictd.nix
index 118d299042d5..ef744439c3d6 100644
--- a/nixos/modules/services/misc/dictd.nix
+++ b/nixos/modules/services/misc/dictd.nix
@@ -11,6 +11,7 @@ with lib;
     services.dictd = {
 
       enable = mkOption {
+        type = types.bool;
         default = false;
         description = ''
           Whether to enable the DICT.org dictionary server.
@@ -18,8 +19,9 @@ with lib;
       };
 
       DBs = mkOption {
+        type = types.listOf types.package;
         default = [];
-        # example = [ pkgs.dictDBs.nld2eng ];
+        example = [ pkgs.dictdDBs.nld2eng ];
         description = ''List of databases to make available.'';
       };
 
