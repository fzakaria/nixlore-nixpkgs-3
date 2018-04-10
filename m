From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/61] postgresqlPackages: remove outdated comments
Date: Tue, 10 Apr 2018 18:24:23 +0000
Message-ID: <38698.patch.0b7377a873c6@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/0b7377a873c6040c76ddd721785ca79b26c089b4
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../servers/sql/postgresql/ext/pg_journal.nix |  6 ----
 pkgs/servers/sql/postgresql/ext/postgis.nix   | 30 -------------------
 2 files changed, 36 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_journal.nix b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
index 956fcd3617f9..1754aec27ab9 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_journal.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
@@ -1,11 +1,5 @@
 { stdenv, fetchFromGitHub, fetchpatch, pkgconfig, postgresql, systemd, openssl }:
 
-# # To enable on NixOS:
-# config.services.postgresql = {
-#   extraPlugins = [ pkgs.pg_journal ];
-#   extraConfig = "shared_preload_libraries = 'pg_journal'";
-# }
-
 stdenv.mkDerivation rec {
   name = "pg_journal-${version}";
   version = "0.2.0";
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 10bce15815be..e2fc89ff0fae 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -11,36 +11,6 @@
 , file
 }:
 
-  /*
-
-  ### NixOS - usage:
-  ==================
-
-    services.postgresql.extraPlugins = [ (pkgs.postgis.override { postgresql = pkgs.postgresql95; }) ];
-
-
-  ### important Postgis implementation details:
-  =============================================
-
-    Postgis provides a shared library implementing many operations. They are
-    exposed to the Postgres SQL interpreter by special SQL queries eg:
-
-      CREATE FUNCTION [...]
-              AS '[..]liblwgeom', 'lwhistogram2d_in' LANGUAGE 'C' IMMUTABLE STRICT; -- WITH (isstrict);
-
-   where liblwgeom is the shared library.
-   Postgis < 1.5 used absolute paths, in NixOS $libdir is always used.
-
-   Thus if you want to use postgresql dumps which were created by non NixOS
-   systems you have to adopt the library path.
-
-
-   ### TODO:
-   =========
-   the bin commands to have gtk gui:
-  */
-
-
 let
   version = "2.4.4";
   sha256 = "1hm8migjb53cymp4qvg1h20yqllmy9f7x0awv5450391i6syyqq6";
