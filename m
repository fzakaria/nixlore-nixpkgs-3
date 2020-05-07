From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: refactor enable option
Date: Thu, 07 May 2020 09:36:12 +0000
Message-ID: <87177.patch.dc78d14d65ef@nixpkgs.nixlore.dev>
In-Reply-To: <87177@nixpkgs.nixlore.dev>
References: <87177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87177/commits/dc78d14d65ef538edfae5c890d6e9ae2b919f70e
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More consistency with other modules (mkEnableOption)
---
 nixos/modules/services/databases/postgresql.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 0b79a996dc78..93f5c1ca5f55 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -34,13 +34,7 @@ in
 
     services.postgresql = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to run PostgreSQL.
-        '';
-      };
+      enable = mkEnableOption "PostgreSQL Server";
 
       package = mkOption {
         type = types.package;
