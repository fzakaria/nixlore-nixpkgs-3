From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.opentelemetry-exporter-otlp-common: init at 0.66b2
Date: Sun, 08 Nov 2026 22:59:55 +0000
Message-ID: <585167.patch.b9ca9e7d9787@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/b9ca9e7d9787d290806d2bed9e2242d2593cb583
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add it as a dependency to various OTLP packages.

Assisted-by: Antigravity (Gemini)
---
 .../default.nix                               | 58 +++++++++-------
 .../default.nix                               |  8 ++-
 .../default.nix                               | 67 +++++++++++--------
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 83 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
index 35d2f9cb22f0..e98f7a0ca01b 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
@@ -18,36 +18,44 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage (finalAttrs: {
-  pname = "opentelemetry-exporter-http-transport";
-  # This package is in the same repository as `opentelemetry-api`,
-  # but its version is synchronized with `opentelemetry-instrumentation` in another repository.
-  inherit (opentelemetry-instrumentation) version;
-  pyproject = true;
+let
+  self = buildPythonPackage (finalAttrs: {
+    pname = "opentelemetry-exporter-http-transport";
+    # This package is in the same repository as `opentelemetry-api`,
+    # but its version is synchronized with `opentelemetry-instrumentation` in another repository.
+    inherit (opentelemetry-instrumentation) version;
+    pyproject = true;
 
-  inherit (opentelemetry-api) src;
+    inherit (opentelemetry-api) src;
 
-  sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-http-transport";
+    sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-http-transport";
 
-  build-system = [ hatchling ];
+    build-system = [ hatchling ];
 
-  dependencies = [ opentelemetry-api ];
+    dependencies = [ opentelemetry-api ];
 
-  optional-dependencies = {
-    requests = [ requests ];
-    urllib3 = [ urllib3 ];
-  };
+    optional-dependencies = {
+      requests = [ requests ];
+      urllib3 = [ urllib3 ];
+    };
 
-  pythonImportsCheck = [ "opentelemetry.exporter.http.transport" ];
+    pythonImportsCheck = [ "opentelemetry.exporter.http.transport" ];
 
-  nativeCheckInputs = [
-    mocket
-    pytestCheckHook
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+    nativeCheckInputs = [
+      mocket
+      pytestCheckHook
+    ]
+    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  meta = opentelemetry-api.meta // {
-    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-http-transport";
-    description = "Pluggable HTTP transports for OpenTelemetry exporters";
-  };
-})
+    doCheck = false;
+
+    # Enable tests via passthru to avoid cyclic dependency with mocket -> fastapi -> opentelemetry-exporter-otlp-proto-http.
+    passthru.tests.${self.pname} = self.overridePythonAttrs { doCheck = true; };
+
+    meta = opentelemetry-api.meta // {
+      homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-http-transport";
+      description = "Pluggable HTTP transports for OpenTelemetry exporters";
+    };
+  });
+in
+self
diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix
index b0dc9be85572..abdabe1bcf28 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix
@@ -1,13 +1,15 @@
 {
   buildPythonPackage,
-  deprecated,
   googleapis-common-protos,
   grpcio,
   hatchling,
   opentelemetry-api,
+  opentelemetry-exporter-otlp-common,
   opentelemetry-exporter-otlp-proto-common,
   opentelemetry-proto,
+  opentelemetry-sdk,
   opentelemetry-test-utils,
+  typing-extensions,
   pytestCheckHook,
 }:
 
@@ -21,12 +23,14 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    deprecated
     googleapis-common-protos
     grpcio
     opentelemetry-api
+    opentelemetry-exporter-otlp-common
     opentelemetry-exporter-otlp-proto-common
     opentelemetry-proto
+    opentelemetry-sdk
+    typing-extensions
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
index b8ded31092ce..622cdc088f96 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
@@ -1,47 +1,60 @@
 {
   buildPythonPackage,
-  deprecated,
   googleapis-common-protos,
   hatchling,
+  mocket,
   opentelemetry-api,
+  opentelemetry-exporter-http-transport,
+  opentelemetry-exporter-otlp-common,
   opentelemetry-exporter-otlp-proto-common,
   opentelemetry-proto,
   opentelemetry-sdk,
   opentelemetry-test-utils,
   requests,
-  responses,
+  typing-extensions,
   pytestCheckHook,
 }:
 
-buildPythonPackage {
-  inherit (opentelemetry-api) version src;
-  pname = "opentelemetry-exporter-otlp-proto-http";
-  pyproject = true;
+let
+  self = buildPythonPackage {
+    inherit (opentelemetry-api) version src;
+    pname = "opentelemetry-exporter-otlp-proto-http";
+    pyproject = true;
 
-  sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-otlp-proto-http";
+    sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-otlp-proto-http";
 
-  build-system = [ hatchling ];
+    build-system = [ hatchling ];
 
-  dependencies = [
-    deprecated
-    googleapis-common-protos
-    opentelemetry-api
-    opentelemetry-exporter-otlp-proto-common
-    opentelemetry-proto
-    opentelemetry-sdk
-    requests
-  ];
+    dependencies = [
+      googleapis-common-protos
+      opentelemetry-api
+      opentelemetry-exporter-http-transport
+      opentelemetry-exporter-otlp-common
+      opentelemetry-exporter-otlp-proto-common
+      opentelemetry-proto
+      opentelemetry-sdk
+      requests
+      typing-extensions
+    ]
+    ++ opentelemetry-exporter-http-transport.optional-dependencies.requests;
 
-  nativeCheckInputs = [
-    opentelemetry-test-utils
-    pytestCheckHook
-    responses
-  ];
+    nativeCheckInputs = [
+      mocket
+      opentelemetry-test-utils
+      pytestCheckHook
+    ];
 
-  pythonImportsCheck = [ "opentelemetry.exporter.otlp.proto.http" ];
+    pythonImportsCheck = [ "opentelemetry.exporter.otlp.proto.http" ];
 
-  meta = opentelemetry-api.meta // {
-    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-otlp-proto-http";
-    description = "OpenTelemetry Collector Protobuf over HTTP Exporter";
+    doCheck = false;
+
+    # Enable tests via passthru to avoid cyclic dependency with mocket -> fastapi.
+    passthru.tests.${self.pname} = self.overridePythonAttrs { doCheck = true; };
+
+    meta = opentelemetry-api.meta // {
+      homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-otlp-proto-http";
+      description = "OpenTelemetry Collector Protobuf over HTTP Exporter";
+    };
   };
-}
+in
+self
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 277327b3e605..8ca4be16beeb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13116,6 +13116,10 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-exporter-otlp
       { };
 
+  opentelemetry-exporter-otlp-common =
+    callPackage ../development/python-modules/opentelemetry-exporter-otlp-common
+      { };
+
   opentelemetry-exporter-otlp-proto-common =
     callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-common
       { };
