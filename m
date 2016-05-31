From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] nginx module: improve statusPage generated code
Date: Tue, 31 May 2016 13:51:54 +0000
Message-ID: <15862.patch.a193fecf0ef3@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862/commits/a193fecf0ef3fb2d048981217d6de7a051212e44
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds ::1 as allowed host and turns of access_log for the status page.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index ba3618cc1013..8385d8e60266 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -84,7 +84,9 @@ let
 
           location /nginx_status {
             stub_status on;
+            access_log off;
             allow 127.0.0.1;
+            allow ::1;
             deny all;
           }
         }
