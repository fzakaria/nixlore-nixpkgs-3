From: "scaroo" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zonminder: Fix database name and username
Date: Sat, 09 Mar 2019 16:25:35 +0000
Message-ID: <57125.patch.56aa491ad792@nixpkgs.nixlore.dev>
In-Reply-To: <57125@nixpkgs.nixlore.dev>
References: <57125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57125/commits/56aa491ad7923a3b2113117ceb99465641bf6905
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #56889 messed up db and use naming while fixing the scope of the initialDatabases property.
This patch fixes the issue.
---
 nixos/modules/services/misc/zoneminder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index 04ddd3ca183a..2bd2f3c7cc08 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -49,8 +49,8 @@ let
     # Database
     ZM_DB_TYPE=mysql
     ZM_DB_HOST=${cfg.database.host}
-    ZM_DB_NAME=${if cfg.database.createLocally then user else cfg.database.username}
-    ZM_DB_USER=${cfg.database.username}
+    ZM_DB_NAME=${cfg.database.name}
+    ZM_DB_USER=${if cfg.database.createLocally then user else cfg.database.username}
     ZM_DB_PASS=${cfg.database.password}
 
     # Web
