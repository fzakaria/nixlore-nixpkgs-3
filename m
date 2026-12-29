From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] surrealdb: 3.3.5 -> 4.0.2
Date: Tue, 29 Dec 2026 21:33:21 +0000
Message-ID: <609135.patch.5229e60dde30@nixpkgs.nixlore.dev>
In-Reply-To: <609135@nixpkgs.nixlore.dev>
References: <609135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609135/commits/5229e60dde30e8d6cb8c91319115fddfa110cc20
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove rocksdb related code
* diff: https://github.com/surrealdb/surrealdb/compare/v3.0.0...v4.0.2
* changelog: https://surrealdb.com/changelog/surrealdb/4.0.2

Related to:
  https://github.com/NixOS/nixpkgs/pull/584181#issuecomment-8198803364
---
 pkgs/by-name/su/surrealdb/package.nix | 32 +++++----------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index f6209730d578..3112769bb335 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -7,24 +7,13 @@
   pkg-config,
   openssl,
   rust-jemalloc-sys,
-  surrealdb-rocksdb,
   zstd,
   testers,
   protobuf,
-
-  backend ? "rocksdb",
 }:
-let
-  rocksdb = surrealdb-rocksdb;
-  hasRocksDB = backend == "rocksdb";
-in
-assert lib.assertMsg (builtins.elem backend [
-  "rocksdb"
-  "surrealkv"
-]) "surrealdb: backend must be one of [ \"rocksdb\" \"surrealkv\" ]";
 rustPlatform.buildRustPackage (finalAttrs: {
-  pname = if hasRocksDB then "surrealdb" else "surrealdb-surrealkv";
-  version = "3.3.5";
+  pname = "surrealdb";
+  version = "4.0.2";
 
   __structuredAttrs = true;
 
@@ -32,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "surrealdb";
     repo = "surrealdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wsv/cs1CDcJgGNX0GaOQkMgQ8yD+u44kw/WfQUPlwQ4=";
+    hash = "sha256-xHSDT7UCWcv4KdVpDyPGoxlwCY6XecfxgBsRoMnZE+k=";
   };
 
-  cargoHash = "sha256-ESfY5tdilbC1Ix6fjjxLyuwl5fsgrBkAJqY36RLZ/tc=";
+  cargoHash = "sha256-GuFirWm1n+GUWFv9UgFElnThL4KV1K17udspXGJxjvY=";
 
   # Upstream hard-codes `aarch64-linux-gnu-gcc` in `.cargo/config.toml`.
   # Remove it so Cargo uses nixpkgs' wrapped C toolchain instead.
@@ -52,16 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "scripting"
     "storage-mem"
     "storage-surrealkv"
-  ]
-  ++ lib.optional hasRocksDB "storage-rocksdb";
+  ];
 
   env = {
     PROTOC = "${protobuf}/bin/protoc";
     PROTOC_INCLUDE = "${protobuf}/include";
-  }
-  // lib.optionalAttrs hasRocksDB {
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
   nativeBuildInputs = [
@@ -91,11 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description =
-      if hasRocksDB then
-        "Scalable, distributed, collaborative, document-graph database, for the realtime web"
-      else
-        "SurrealDB with the SurrealKV storage backend";
+    description = "Scalable, distributed, collaborative, document-graph database, for the realtime web";
     homepage = "https://surrealdb.com/";
     mainProgram = "surreal";
     license = lib.licenses.bsl11;
