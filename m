From: "Alexandre Mazari" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zoneminder: database.createLocally fix
Date: Tue, 05 Mar 2019 16:03:05 +0000
Message-ID: <56889.patch.681f59ae9d61@nixpkgs.nixlore.dev>
In-Reply-To: <56889@nixpkgs.nixlore.dev>
References: <56889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56889/commits/681f59ae9d610d1b37b90905f06f4e6c4921622d
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix syntax error and use the correct variable (cfg.database.username) when not creating the db locally.
---
 nixos/modules/services/misc/zoneminder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index d3eebb3d6717..cc0369efb02a 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -49,7 +49,7 @@ let
     # Database
     ZM_DB_TYPE=mysql
     ZM_DB_HOST=${cfg.database.host}
-    ZM_DB_NAME=${if cfg.database.createLocally user else cfg.database.name}
+    ZM_DB_NAME=${if cfg.database.createLocally then user else cfg.database.username}
     ZM_DB_USER=${cfg.database.username}
     ZM_DB_PASS=${cfg.database.password}
 
