From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] liquibase-3.5.3 (update) adding PostgreSQL support
Date: Fri, 15 Dec 2017 01:14:18 +0000
Message-ID: <32688.patch.7d4d8733e251@nixpkgs.nixlore.dev>
In-Reply-To: <32688@nixpkgs.nixlore.dev>
References: <32688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32688/commits/7d4d8733e251ac383771736ceb48a9749b608748
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/liquibase/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
index 11932965af49..09f1442b3180 100644
--- a/pkgs/development/tools/database/liquibase/default.nix
+++ b/pkgs/development/tools/database/liquibase/default.nix
@@ -1,12 +1,14 @@
 { stdenv, fetchurl, writeText, jre, makeWrapper, fetchMavenArtifact
-, mysqlSupport ? true, mysql_jdbc ? null }:
+, mysqlSupport ? true, mysql_jdbc ? null
+, postgresSupport ? true, postgresql_jdbc ? null }:
 
 assert mysqlSupport -> mysql_jdbc != null;
+assert postgresSupport -> postgresql_jdbc != null;
 
 with stdenv.lib;
 let
-  extraJars = optional mysqlSupport mysql_jdbc;
-
+  extraJars = optional mysqlSupport mysql_jdbc ++
+    optional postgresSupport postgresql_jdbc;
 in
 
 stdenv.mkDerivation rec {
