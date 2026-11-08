From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-analytics-data: init at 0.23.3
Date: Sun, 08 Nov 2026 22:27:32 +0000
Message-ID: <585148.patch.c4af61b8dac0@nixpkgs.nixlore.dev>
In-Reply-To: <585148@nixpkgs.nixlore.dev>
References: <585148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585148/commits/c4af61b8dac09c9b723cd7eb0342c164f3d0f352
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-analytics-data/default.nix         | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-analytics-data/default.nix

diff --git a/pkgs/development/python-modules/google-analytics-data/default.nix b/pkgs/development/python-modules/google-analytics-data/default.nix
new file mode 100644
index 000000000000..1ac44f172fb6
--- /dev/null
+++ b/pkgs/development/python-modules/google-analytics-data/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  google-api-core,
+  google-auth,
+  grpcio,
+  proto-plus,
+  protobuf,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "google-analytics-data";
+  version = "0.23.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-analytics-data-v${finalAttrs.version}";
+    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/google-analytics-data";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    google-api-core
+    google-auth
+    grpcio
+    proto-plus
+    protobuf
+  ]
+  ++ google-api-core.optional-dependencies.grpc;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "google.analytics.data"
+    "google.analytics.data_v1beta"
+  ];
+
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
+  meta = {
+    description = "Python Client for Google Analytics Data";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-analytics-data";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-analytics-data/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dshatz ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1990af046332..6b01b7bf7956 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7188,6 +7188,8 @@ self: super: with self; {
 
   google-air-quality-api = callPackage ../development/python-modules/google-air-quality-api { };
 
+  google-analytics-data = callPackage ../development/python-modules/google-analytics-data { };
+
   google-api-core = callPackage ../development/python-modules/google-api-core { };
 
   google-api-python-client = callPackage ../development/python-modules/google-api-python-client { };
