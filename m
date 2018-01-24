From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Pyrseas: updating after review
Date: Wed, 24 Jan 2018 13:42:15 +0000
Message-ID: <34225.patch.9da9c6b6fcce@nixpkgs.nixlore.dev>
In-Reply-To: <34225@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225/commits/9da9c6b6fcceb62de12284f40725d573839592ac
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/pyrseas/default.nix        | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
index ed958d544e50..20123a0600e7 100644
--- a/pkgs/development/tools/database/pyrseas/default.nix
+++ b/pkgs/development/tools/database/pyrseas/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, python2Packages, fetchFromGitHub }:
+{ stdenv, pythonPackages, fetchFromGitHub }:
 
 let
-  pgdbconn = python2Packages.buildPythonPackage rec {
-    name = "pgdbconn-${version}";
+  pgdbconn = pythonPackages.buildPythonPackage rec {
+    pname = "pgdbconn";
     version = "0.8.0";
     src = fetchFromGitHub {
       owner = "perseas";
@@ -13,14 +13,14 @@ let
     # The tests are impure (they try to access a PostgreSQL server)
     doCheck = false;
     propagatedBuildInputs = [
-      python2Packages.psycopg2
-      python2Packages.pytest
+      pythonPackages.psycopg2
+      pythonPackages.pytest
     ];
   };
 in
 
-python2Packages.buildPythonPackage rec {
-  name = "pyrseas-${version}";
+pythonPackages.buildPythonApplication rec {
+  pname = "pyrseas";
   version = "0.8.0";
   src = fetchFromGitHub {
     owner = "perseas";
@@ -31,9 +31,9 @@ python2Packages.buildPythonPackage rec {
   # The tests are impure (they try to access a PostgreSQL server)
   doCheck = false;
   propagatedBuildInputs = [
-    python2Packages.psycopg2
-    python2Packages.pytest
-    python2Packages.pyyaml
+    pythonPackages.psycopg2
+    pythonPackages.pytest
+    pythonPackages.pyyaml
     pgdbconn
   ];
   meta = {
