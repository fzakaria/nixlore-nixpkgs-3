From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] nixos/nginx: skip default_server_flag check on gixy by default
Date: Tue, 16 Dec 2025 21:41:41 +0000
Message-ID: <471466.patch.601c06fb14f0@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/601c06fb14f0466f196fca3b6ffa7b36d4f8dd95
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The worst that can happen is that a random vhost gets served when nginx
is accessed in an unexpected way.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 5c1b6c85ebac..17f9acb03679 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1449,7 +1449,7 @@ in
 
         skips = lib.mkOption {
           type = types.listOf types.str;
-          default = [ ];
+          default = [ "default_server_flag" ];
           example = [ "version_disclosure" ];
           description = ''
             List of gixy checks to skip.
