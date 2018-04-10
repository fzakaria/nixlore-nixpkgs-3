From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/61] nixos/tests: migrate to new postgresql api
Date: Tue, 10 Apr 2018 18:23:51 +0000
Message-ID: <38698.patch.2f32398f5495@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/2f32398f5495a01224df2d3bb8a21ba1fc476cc3
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/pgjwt.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/pgjwt.nix b/nixos/tests/pgjwt.nix
index a2d81288c812..953d8594787c 100644
--- a/nixos/tests/pgjwt.nix
+++ b/nixos/tests/pgjwt.nix
@@ -1,10 +1,12 @@
 import ./make-test.nix ({ pkgs, lib, ...}:
 let
+  pgsql = pkgs.postgresqlPackages;
+
   test = with pkgs; runCommand "patch-test" {
-    nativeBuildInputs = [ pgjwt ];
+    nativeBuildInputs = [ pgsql.pgjwt ];
   }
   ''
-    sed -e '12 i CREATE EXTENSION pgcrypto;\nCREATE EXTENSION pgtap;\nSET search_path TO tap,public;' ${pgjwt.src}/test.sql > $out;
+    sed -e '12 i CREATE EXTENSION pgcrypto;\nCREATE EXTENSION pgtap;\nSET search_path TO tap,public;' ${pgsql.pgjwt.src}/test.sql > $out;
   '';
 in
 with pkgs; {
@@ -18,7 +20,8 @@ with pkgs; {
     {
       services.postgresql = {
         enable = true;
-        extraPlugins = [ pgjwt pgtap ];
+        packages = pgsql;
+        plugins = p: [ p.pgjwt p.pgtap ];
       };
     };
   };
