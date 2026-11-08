From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.opentelemetry-exporter-otlp-common: init at 0.66b2
Date: Sun, 08 Nov 2026 22:59:55 +0000
Message-ID: <585167.patch.cc0b8b262a1d@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/cc0b8b262a1db6312817fc8a3eb7999043961b9e
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108225955.PJRF3ib-mcE4RFWACzFrpgkUMqjoVdUTkAS_P3fUxg4@z>

Add it as a dependency to various OTLP packages.
---
 .../default.nix                               | 38 +++++++++++++++++++
 .../default.nix                               |  8 +++-
 .../default.nix                               | 12 ++++--
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 56 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix
new file mode 100644
index 000000000000..7e12f575b555
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  hatchling,
+  opentelemetry-api,
+  opentelemetry-exporter-http-transport,
+  opentelemetry-instrumentation,
+  opentelemetry-sdk,
+  opentelemetry-test-utils,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  inherit (opentelemetry-api) src;
+  inherit (opentelemetry-instrumentation) version;
+  pname = "opentelemetry-exporter-otlp-common";
+  pyproject = true;
+
+  sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-otlp-common";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    opentelemetry-sdk
+    opentelemetry-exporter-http-transport
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "opentelemetry.exporter.otlp.common" ];
+
+  meta = opentelemetry-api.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-otlp-common";
+    description = "OpenTelemetry OTLP HTTP export utilities";
+  };
+}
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
index b8ded31092ce..149b2f91ef7e 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
@@ -1,15 +1,17 @@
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
 
@@ -23,19 +25,21 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    deprecated
     googleapis-common-protos
     opentelemetry-api
+    opentelemetry-exporter-http-transport
+    opentelemetry-exporter-otlp-common
     opentelemetry-exporter-otlp-proto-common
     opentelemetry-proto
     opentelemetry-sdk
     requests
+    typing-extensions
   ];
 
   nativeCheckInputs = [
+    mocket
     opentelemetry-test-utils
     pytestCheckHook
-    responses
   ];
 
   pythonImportsCheck = [ "opentelemetry.exporter.otlp.proto.http" ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 183e47dadd8f..e6892a6956fa 100644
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
