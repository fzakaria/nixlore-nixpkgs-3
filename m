From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/61] nixos/tests: touch up pgjwt tests
Date: Tue, 10 Apr 2018 18:24:16 +0000
Message-ID: <38698.patch.2fc694e6e9ac@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/2fc694e6e9ac0cf96075b20c77363d66ce8ebfe2
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/pgjwt.nix | 32 +++++++++++---------------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/pgjwt.nix b/nixos/tests/pgjwt.nix
index 953d8594787c..9f4cce806b42 100644
--- a/nixos/tests/pgjwt.nix
+++ b/nixos/tests/pgjwt.nix
@@ -1,40 +1,30 @@
 import ./make-test.nix ({ pkgs, lib, ...}:
+
 let
-  pgsql = pkgs.postgresqlPackages;
+  pgjwt = pkgs.postgresqlPackages.pgjwt;
+  pg_prove = "${pkgs.perlPackages.TAPParserSourceHandlerpgTAP}/bin/pg_prove";
 
-  test = with pkgs; runCommand "patch-test" {
-    nativeBuildInputs = [ pgsql.pgjwt ];
-  }
-  ''
-    sed -e '12 i CREATE EXTENSION pgcrypto;\nCREATE EXTENSION pgtap;\nSET search_path TO tap,public;' ${pgsql.pgjwt.src}/test.sql > $out;
+  test = pkgs.runCommand "test.sql" {} ''
+    sed -e '12 i CREATE EXTENSION pgcrypto;\nCREATE EXTENSION pgtap;\nSET search_path TO tap,public;' ${pgjwt.src}/test.sql > $out;
   '';
 in
-with pkgs; {
+{
   name = "pgjwt";
-  meta = with lib.maintainers; {
-    maintainers = [ spinus willibutz ];
-  };
+  meta.maintainers = with lib.maintainers; [ thoughtpolice spinus willibutz ];
 
   nodes = {
-    master = { ... }:
-    {
+    master = { ... }: {
       services.postgresql = {
         enable = true;
-        packages = pgsql;
-        plugins = p: [ p.pgjwt p.pgtap ];
+        plugins = p: with p; [ pgjwt pgtap ];
       };
     };
   };
 
-  testScript = { nodes, ... }:
-  let
-    sqlSU = "${nodes.master.config.services.postgresql.superUser}";
-    pgProve = "${pkgs.perlPackages.TAPParserSourceHandlerpgTAP}";
-  in
-  ''
+  testScript = { nodes, ... }: ''
     startAll;
     $master->waitForUnit("postgresql");
     $master->copyFileFromHost("${test}","/tmp/test.sql");
-    $master->succeed("${pkgs.sudo}/bin/sudo -u ${sqlSU} PGOPTIONS=--search_path=tap,public ${pgProve}/bin/pg_prove -d postgres -v -f /tmp/test.sql");
+    $master->succeed("${pkgs.sudo}/bin/sudo -u postgres PGOPTIONS=--search_path=tap,public ${pg_prove} -v -d postgres -f /tmp/test.sql");
   '';
 })
