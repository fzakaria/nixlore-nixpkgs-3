From: "Ben Moseley" <ben@moseley.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Postgis. raster. $prefix -> $prefix/bin
Date: Sat, 24 Jan 2015 07:56:44 +0000
Message-ID: <5926.patch.a828f6332b9a@nixpkgs.nixlore.dev>
In-Reply-To: <5926@nixpkgs.nixlore.dev>
References: <5926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5926/commits/a828f6332b9ad2bd49f26eb37491f4f74d63f743
X-GitHub-Login: benmos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/postgis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/postgis/default.nix b/pkgs/development/libraries/postgis/default.nix
index a6422c85127f..8d588a2cbefa 100644
--- a/pkgs/development/libraries/postgis/default.nix
+++ b/pkgs/development/libraries/postgis/default.nix
@@ -161,10 +161,10 @@ in rec {
     '';
     postConfigure = ''
       sed -i "s|@mkdir -p \$(DESTDIR)\$(PGSQL_BINDIR)||g ;
-              s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix|g
+              s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix/bin|g
               " \
           "raster/loader/Makefile";
-      sed -i "s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix|g
+      sed -i "s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix/bin|g
               " \
           "raster/scripts/python/Makefile";
     '';
