From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/clickhouse: Type the one option
Date: Sun, 29 Dec 2019 23:14:21 +0000
Message-ID: <76667.patch.a758263b8713@nixpkgs.nixlore.dev>
In-Reply-To: <76667@nixpkgs.nixlore.dev>
References: <76667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76667/commits/a758263b8713c28f331694169aa2cd3628a85b12
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/clickhouse.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index dbabcae43ee5..c763dc678368 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -8,16 +8,7 @@ with lib;
   ###### interface
 
   options = {
-
-    services.clickhouse = {
-
-      enable = mkOption {
-        default = false;
-        description = "Whether to enable ClickHouse database server.";
-      };
-
-    };
-
+    services.clickhouse.enable = mkEnableOption "ClickHouse database server";
   };
 
 
