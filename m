From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] nixos/nginx: skip try_files_is_evil_too by default
Date: Tue, 16 Dec 2025 21:41:42 +0000
Message-ID: <471466.patch.f99a9a46c2d9@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/f99a9a46c2d9993e0b2b1f1a46a1cc4228595851
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires individual trade-offs between stat() syscalls for requests
and enabling the open file cache, which may not be desirable.
---
 nixos/modules/services/web-servers/nginx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 17f9acb03679..adfed0faa42e 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1449,7 +1449,11 @@ in
 
         skips = lib.mkOption {
           type = types.listOf types.str;
-          default = [ "default_server_flag" ];
+          default = [
+            "default_server_flag"
+            # open_file_cache vs stat syscalls
+            "try_files_is_evil_too"
+          ];
           example = [ "version_disclosure" ];
           description = ''
             List of gixy checks to skip.
