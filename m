From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/61] postgresqlPackages.postgis: fix gdal against the same postgresql the extension is built against
Date: Tue, 10 Apr 2018 18:24:11 +0000
Message-ID: <38698.patch.429f350e5bac@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/429f350e5bacea4e1eb9ec1dc027679d10196458
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDAL's Postgres support had a weird cyclic dependency: GDAL depends on
Postgres (for possible spatial information querying for GDAL clients),
and PostGIS depends on GDAL. This sounds fine, except it has a dirty
follow up: GDAL is *only* built against the default version of
PostgreSQL. This means if you try to use a non-default version of
Postgres with PostGIS, it pulls in GDAL, which pulls in some other
version of Postgres. This results in weird situations like PostgreSQL
9.4 + PostGIS depending on PostgreSQL 9.6 in their closure.

In a previous experiment I tried making this optional, but there's a
better way: instead of making it optional, we simply let the default
'gdal' expression depend on 'postgresql' (whatever version the default
might be), and then we simply override the version of GDAL used by
postgis to be the *same* postgres that postgis is built against. This
effectively results in a private copy of gdal that only is used by the
postgis extension builds.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index ccd48f751683..75da52a0eeb5 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -87,7 +87,14 @@ let
           v8 = pkgs.v8_6_x;
         };
 
-        postgis = callPackage ./ext/postgis.nix {};
+        postgis = callPackage ./ext/postgis.nix {
+          ## NOTE: set postgresql to the version we use, so we don't end up in
+          ## the odd case where 'gdal' pulls in a different postgresql version and
+          ## causes various versions to depend on each other. e.g. if 9.6 is the
+          ## default and this is not overridden, and you choose 10, then psql 10's
+          ## closure will depend on psql 9.6
+          gdal = pkgs.gdal.override { inherit postgresql; };
+        };
 
         timescaledb = callPackage ./ext/timescaledb.nix {};
 
