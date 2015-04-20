From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql: /run/mysql now 0755 (instead 0700)
Date: Mon, 20 Apr 2015 13:32:57 +0000
Message-ID: <7482.patch.db79335c0785@nixpkgs.nixlore.dev>
In-Reply-To: <7482@nixpkgs.nixlore.dev>
References: <7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7482/commits/db79335c0785fae6665c59ca9bee8b24685ffb0d
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/7482
---
 nixos/modules/services/databases/mysql.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 05b13492052a..b5919047cc11 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -176,11 +176,11 @@ in
                 touch /tmp/mysql_init
             fi
 
-            mkdir -m 0700 -p ${cfg.pidDir}
+            mkdir -m 0755 -p ${cfg.pidDir}
             chown -R ${cfg.user} ${cfg.pidDir}
 
             # Make the socket directory
-            mkdir -m 0700 -p /run/mysqld
+            mkdir -m 0755 -p /run/mysqld
             chown -R ${cfg.user} /run/mysqld
           '';
 
