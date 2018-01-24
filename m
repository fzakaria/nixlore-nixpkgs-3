From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Replacing python27Packages with python2Packages
Date: Wed, 24 Jan 2018 13:42:13 +0000
Message-ID: <34225.patch.ac94e26326f9@nixpkgs.nixlore.dev>
In-Reply-To: <34225@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225/commits/ac94e26326f918c913970d7f792109d4a9d7d99a
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/pyrseas/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
index 80334378278a..2fdcea49992f 100644
--- a/pkgs/development/tools/database/pyrseas/default.nix
+++ b/pkgs/development/tools/database/pyrseas/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, python27Packages, fetchFromGitHub }:
+{ stdenv, python2Packages, fetchFromGitHub }:
 
 let
-  pgdbconn = python27Packages.buildPythonPackage rec {
+  pgdbconn = python2Packages.buildPythonPackage rec {
     name = "pgdbconn-${version}";
     version = "0.8.0";
     src = fetchFromGitHub {
@@ -12,13 +12,13 @@ let
     };
     doCheck = false;
     propagatedBuildInputs = [
-      python27Packages.psycopg2
-      python27Packages.pytest
+      python2Packages.psycopg2
+      python2Packages.pytest
     ];
   };
 in
 
-python27Packages.buildPythonPackage rec {
+python2Packages.buildPythonPackage rec {
   name = "pyrseas-${version}";
   version = "0.8.0";
   src = fetchFromGitHub {
@@ -29,9 +29,9 @@ python27Packages.buildPythonPackage rec {
   };
   doCheck = false;
   propagatedBuildInputs = [
-    python27Packages.psycopg2
-    python27Packages.pytest
-    python27Packages.pyyaml
+    python2Packages.psycopg2
+    python2Packages.pytest
+    python2Packages.pyyaml
     pgdbconn
   ];
   meta = {
