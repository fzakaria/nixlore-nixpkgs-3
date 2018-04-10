From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/61] postgresqlPackages: simplify versionCheck comparisons
Date: Tue, 10 Apr 2018 18:23:59 +0000
Message-ID: <38698.patch.af3d0e533e6b@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/af3d0e533e6bb2dda48959561e3d36bebeb03d79
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extensions need to compare against the version of PostgreSQL they're
building against, so providing a partially applied function is easier
and less verbose for these cases.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix         | 1 +
 pkgs/servers/sql/postgresql/ext/pg_cron.nix     | 2 +-
 pkgs/servers/sql/postgresql/ext/pg_partman.nix  | 2 +-
 pkgs/servers/sql/postgresql/ext/pg_topn.nix     | 2 +-
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 2 +-
 5 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 9b03136a75e8..a2892bfdac9e 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -91,6 +91,7 @@ let
 
     passthru = {
       inherit readline psqlSchema;
+      compareVersion = builtins.compareVersions version;
     };
 
     meta = with lib; {
diff --git a/pkgs/servers/sql/postgresql/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
index 98bcc32b53db..25118f7c758a 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_cron.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = builtins.compareVersions postgresql.version "9.5" >= 0;
+    versionCheck = postgresql.compareVersion "9.5" >= 0;
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
index 486c62624740..2b951e6abb6e 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = builtins.compareVersions postgresql.version "9.4" >= 0;
+    versionCheck = postgresql.compareVersion "9.4" >= 0;
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/sql/postgresql/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
index 89c3867cd0e5..00b712975a31 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_topn.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = builtins.compareVersions postgresql.version "9.4" >= 0;
+    versionCheck = postgresql.compareVersion "9.4" >= 0;
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index fb11472f123f..6cb9160625f0 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = builtins.compareVersions postgresql.version "9.6" >= 0;
+    versionCheck = postgresql.compareVersion "9.6" >= 0;
   };
 
   meta = with stdenv.lib; {
