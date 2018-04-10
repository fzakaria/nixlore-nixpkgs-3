From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/61] nixos/postgresql: kill ugly hack, now that postgresql has 'version' attrs
Date: Tue, 10 Apr 2018 18:23:45 +0000
Message-ID: <38698.patch.2842c505f8d6@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/2842c505f8d6795a9c2bbec6c8dfc9e1eb23269c
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 6958c52689d5..121ccd15afc9 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -10,7 +10,7 @@ let
   postgresqlAndPlugins = pg:
     if cfg.extraPlugins == [] then pg
     else pkgs.buildEnv {
-      name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
+      name = "postgresql-and-plugins-${pg.version}";
       paths = [ pg pg.lib ] ++ cfg.extraPlugins;
       buildInputs = [ pkgs.makeWrapper ];
       postBuild =
