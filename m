From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] python3Packages.nemo-relay: 0.11.2 -> 1.0.1
Date: Mon, 28 Dec 2026 03:58:44 +0000
Message-ID: <608339.patch.578268d9c558@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/578268d9c558d31cfe757b038e194f0a77d63d5c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035844.5oX4WRl6AeROmrE-fyuDQUmXMhAZSso2HGRVUgIt4IM@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/nemo-relay/default.nix     | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index 413567dba678..2dcba0a9a08e 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aws-lc,
+  buildPackages,
   buildPythonPackage,
   fetchFromGitHub,
   pkg-config,
@@ -37,19 +38,27 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nemo-relay";
-  version = "0.11.2";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nemo-relay";
     tag = finalAttrs.version;
-    hash = "sha256-xP4MTwHVpks4ItKucIvF1ChWdlCOmTZ6kHg489efuoo=";
+    hash = "sha256-I0TSw9zEK93jO6f66rprNubjZNzSU2icWWExZUu1FQE=";
   };
 
   postPatch = ''
     substituteInPlace Cargo.toml \
-      --replace-fail '"0.11.0"' '"${finalAttrs.version}"'
+      --replace-fail '"1.0.0"' '"${finalAttrs.version}"' \
+      --replace-fail '"=1.0.0"' '"=${finalAttrs.version}"'
+    substituteInPlace crates/worker-proto/build.rs \
+      --replace-fail 'prost.protoc_executable(protoc_bin_vendored::protoc_bin_path()?);' "" \
+      --replace-fail 'let dependency = validation_dependency()?;' \
+        'let dependency = std::path::PathBuf::from("${finalAttrs.cargoDeps}/source-registry-0/prost-protovalidate-types-0.6.0/proto");'
+    sed -i '/^\/\/\/ Export only the locked dependency/,$d' crates/worker-proto/build.rs
+    substituteInPlace pyproject.toml \
+      --replace-fail 'nemo-relay-cli-bin==1.0.0' 'nemo-relay-cli-bin==${finalAttrs.version}'
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -58,7 +67,12 @@ buildPythonPackage (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-ng5UYXMXHVA3jG9PRk2L4W9FVM6XAcHoOyeWkMS702I=";
+    hash = "sha256-KcsTAD858pl8wBbeQBYXOg0EKWRiWiwhpeYrORzeyBM=";
+  };
+
+  env = {
+    PROTOC = lib.getExe buildPackages.protobuf;
+    PROTOC_INCLUDE = "${buildPackages.protobuf.proto}/include";
   };
 
   nativeBuildInputs = [
@@ -111,6 +125,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
     rm -r python/nemo_relay
   '';
 
@@ -135,9 +150,6 @@ buildPythonPackage (finalAttrs: {
     "python/tests/test_public_type_contracts.py"
     # requires some test fixtures to be set up
     "python/tests/test_dynamic_plugin_host.py"
-    # failed to build the OTLP exporter: tls.certificate/client_certificate/private_key: invalid TLS trust or client identity
-    "python/tests/test_observability_plugin.py"
-    "python/tests/test_types.py"
   ];
 
   pythonImportsCheck = [
