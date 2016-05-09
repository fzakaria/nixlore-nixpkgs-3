From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] further configuration for customer
Date: Mon, 09 May 2016 09:35:59 +0000
Message-ID: <15317.patch.0d82586fea6f@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/0d82586fea6fe2c9f8bdf196e09c80ff9a59daa5
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mysql.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/flyingcircus/roles/mysql.nix b/nixos/modules/flyingcircus/roles/mysql.nix
index e6af7d9f21cd..bba34e5f171e 100644
--- a/nixos/modules/flyingcircus/roles/mysql.nix
+++ b/nixos/modules/flyingcircus/roles/mysql.nix
@@ -70,6 +70,7 @@ in
             table_definition_cache     = 512
             open_files_limit           = 65535
             sysdate-is-now             = 1
+            sql_mode                   = NO_ENGINE_SUBSTITUTION
 
             init-connect               = 'SET NAMES utf8 COLLATE utf8_unicode_ci'
             character-set-server       = utf8
