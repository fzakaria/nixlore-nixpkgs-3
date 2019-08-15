From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresql/tds_fdw: mark broken for PG >= 11
Date: Thu, 15 Aug 2019 00:15:59 +0000
Message-ID: <66657.patch.bd331e42f561@nixpkgs.nixlore.dev>
In-Reply-To: <66657@nixpkgs.nixlore.dev>
References: <66657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66657/commits/bd331e42f561e26689bb231aadeefd42d085963f
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release with fix is still in alpha
https://github.com/tds-fdw/tds_fdw/releases
---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index 3a4e0cba6026..590d46b430ea 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.steve-chavez ];
     platforms   = postgresql.meta.platforms;
     license     = licenses.postgresql;
+    broken = versionAtLeast postgresql.version "11.0";
   };
 }
