From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.granian: 2.8.8 -> 3.0.0
Date: Wed, 30 Dec 2026 00:04:51 +0000
Message-ID: <609207.patch.4f311186f54f@nixpkgs.nixlore.dev>
In-Reply-To: <609207@nixpkgs.nixlore.dev>
References: <609207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609207/commits/4f311186f54f690daf2a44d97b74f96c3f304d63
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/emmett-framework/granian/compare/v2.8.8...v3.0.0

Changelog: https://github.com/emmett-framework/granian/releases/tag/v3.0.0
---
 .../python-modules/granian/default.nix        | 22 ++++++++++++-------
 .../python-modules/granian/no-alloc.patch     | 18 +++++++--------
 2 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 7a921182d27d..d21cf71e738f 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -14,21 +14,20 @@
   pytest-asyncio,
   python-dotenv,
   websockets,
-  httpx,
-  sniffio,
+  punkreq,
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.8.8";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-dIm8b5LMIb5H2mTzSV/xa497R78GaHrLn9NhgBLwAps=";
+    hash = "sha256-6DtudLB2Dldqnx6MB+4JVAOi5hvJrjVqwsXUhV0qdcQ=";
   };
 
   # Granian forces a custom allocator for all the things it runs,
@@ -42,7 +41,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "granian";
     inherit version src;
-    hash = "sha256-Ykymd9cGOZ5P/5exdIiOehXLP3jB/BEFu21uZ17sqAA=";
+    hash = "sha256-75wbsxw3W6OBAUaIrEv6MzrohTxsSZWo2gTqFw+dBZk=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -60,6 +59,8 @@ buildPythonPackage rec {
     reload = [ watchfiles ];
     # rloop = [ rloop ]; # not packaged
     uvloop = [ uvloop ];
+    # winloop = [ winloop ]; # not packaged
+    # zuvloop = [ zuvloop ]; # not packaged
   };
 
   nativeCheckInputs = [
@@ -67,8 +68,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-asyncio
     websockets
-    httpx
-    sniffio
+    punkreq
   ];
 
   preCheck = ''
@@ -127,7 +127,13 @@ buildPythonPackage rec {
     };
   };
 
-  pythonImportsCheck = [ "granian" ];
+  pythonImportsCheck = [
+    "granian"
+    "granian.asgi"
+    "granian.http"
+    "granian.rsgi"
+    "granian.wsgi"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/development/python-modules/granian/no-alloc.patch b/pkgs/development/python-modules/granian/no-alloc.patch
index bd885bab87ed..9b7561a8396f 100644
--- a/pkgs/development/python-modules/granian/no-alloc.patch
+++ b/pkgs/development/python-modules/granian/no-alloc.patch
@@ -1,16 +1,16 @@
 diff --git a/Cargo.toml b/Cargo.toml
-index a33fb2c..8426d66 100644
+index 2cf9f35..8955a76 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -46,3 +46,2 @@ itertools = "0.14"
- log = "0.4"
--mimalloc = { version = "0.1.49", default-features = false, features = ["local_dynamic_tls"], optional = true }
+@@ -47,3 +47,2 @@ log = "0.4"
+ memchr = "=2.8"
+-mimalloc = { version = "=3.7", default-features = false, features = ["local_dynamic_tls"], optional = true }
  mime_guess = "=2.0"
-@@ -58,3 +57,2 @@ socket2 = { version = "=0.6", features = ["all"] }
- sysinfo = "=0.39"
--tikv-jemallocator = { version = "=0.7", default-features = false, features = ["disable_initial_exec_tls"], optional = true }
+@@ -59,3 +58,2 @@ socket2 = { version = "=0.6", features = ["all"] }
+ sysinfo = "=0.40"
+-tikv-jemallocator = { version = "=0.8", default-features = false, features = ["disable_initial_exec_tls"], optional = true }
  tls-listener = { version = "=0.11", git = "https://github.com/gi0baro/tls-listener.git", branch = "0.11.x", features = ["rustls-ring", "rustls-tls12"] }
-@@ -68,6 +66,2 @@ pyo3-build-config = "=0.27"
+@@ -69,6 +67,2 @@ pyo3-build-config = "=0.30"
  
 -[features]
 -jemalloc = ["dep:tikv-jemallocator"]
@@ -18,7 +18,7 @@ index a33fb2c..8426d66 100644
 -
  [profile.release]
 diff --git a/src/lib.rs b/src/lib.rs
-index f3a8218..805b725 100644
+index b95b332..5363238 100644
 --- a/src/lib.rs
 +++ b/src/lib.rs
 @@ -1,9 +1 @@
