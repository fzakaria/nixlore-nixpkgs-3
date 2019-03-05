From: "Alexandre Mazari" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zoneminder: Fix mysql username to match unix username
Date: Tue, 05 Mar 2019 16:03:04 +0000
Message-ID: <56889.patch.cc41d73bbc8d@nixpkgs.nixlore.dev>
In-Reply-To: <56889@nixpkgs.nixlore.dev>
References: <56889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56889/commits/cc41d73bbc8d3b2894b20ac61f5d01533456e813
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When database.createLocally is used, a mysql user is created with the ensureUsers directive.
It ensures that the unix user with the name provided exists and can connect to MySQL through socket.
Thus, the MySQL username used by php/perl scripts must match the unix user owning the server PID.

This patch sets the default mysql to 'zoneminder' instead of 'zmuser'.
---
 nixos/modules/services/misc/zoneminder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index 225123b7f1ed..d3eebb3d6717 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -49,7 +49,7 @@ let
     # Database
     ZM_DB_TYPE=mysql
     ZM_DB_HOST=${cfg.database.host}
-    ZM_DB_NAME=${cfg.database.name}
+    ZM_DB_NAME=${if cfg.database.createLocally user else cfg.database.name}
     ZM_DB_USER=${cfg.database.username}
     ZM_DB_PASS=${cfg.database.password}
 
