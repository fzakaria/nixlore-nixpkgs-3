From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.llama-index-vector-stores-postgres: relax sqlalchemy
Date: Thu, 31 Dec 2026 16:12:43 +0000
Message-ID: <609884.patch.8432995dd876@nixpkgs.nixlore.dev>
In-Reply-To: <609884@nixpkgs.nixlore.dev>
References: <609884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609884/commits/8432995dd87681481389dc0dd145c989c28ffcfe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-postgres/default.nix       | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
index b4e8b012d72f..3f5602d0f273 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
@@ -7,6 +7,7 @@
   pgvector,
   hatchling,
   psycopg2,
+  sqlalchemy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -20,9 +21,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-4vNALIDQ2EO4nsP9b6yME706HsyfhyA3Z4zgr422hOI=";
   };
 
-  pythonRemoveDeps = [ "psycopg2-binary" ];
+  pythonRemoveDeps = ["psycopg2-binary" ];
 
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
