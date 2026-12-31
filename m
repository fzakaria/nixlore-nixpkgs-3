From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.llama-index-vector-stores-postgres: relax sqlalchemy
Date: Thu, 31 Dec 2026 16:12:43 +0000
Message-ID: <609884.patch.7444bac19820@nixpkgs.nixlore.dev>
In-Reply-To: <609884@nixpkgs.nixlore.dev>
References: <609884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609884/commits/7444bac1982090ce68cc22f1b506204d6eaea1c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-postgres/default.nix         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
index b4e8b012d72f..0725547e24cd 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
@@ -7,6 +7,7 @@
   pgvector,
   hatchling,
   psycopg2,
+  sqlalchemy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -22,7 +23,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonRemoveDeps = [ "psycopg2-binary" ];
 
-  pythonRelaxDeps = [ "pgvector" ];
+  pythonRelaxDeps = [
+    "pgvector"
+    "sqlalchemy"
+  ];
 
   build-system = [ hatchling ];
 
@@ -31,6 +35,7 @@ buildPythonPackage (finalAttrs: {
     llama-index-core
     pgvector
     psycopg2
+    sqlalchemy
   ];
 
   pythonImportsCheck = [ "llama_index.vector_stores.postgres" ];
