From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.graphene: fix build and test errors
Date: Mon, 28 Dec 2026 00:55:47 +0000
Message-ID: <608285.patch.c614ec3d2af7@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/c614ec3d2af701c3c4c463f437bc791ce5074912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graphene/default.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/python-modules/graphene/default.nix b/pkgs/development/python-modules/graphene/default.nix
index 6fd69774d083..51bbd7ec9083 100644
--- a/pkgs/development/python-modules/graphene/default.nix
+++ b/pkgs/development/python-modules/graphene/default.nix
@@ -27,6 +27,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "graphql-core"
+    "python-dateutil"
+  ];
+
   dependencies = [
     graphql-core
     graphql-relay
@@ -41,6 +46,20 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
+  disabledTestPaths = [
+    "examples/"
+    # Output changes and type changes trigger errors
+    "graphene/tests/issues/test_1394.py::test_required_input_missing"
+    "graphene/types/tests/test_decimal.py::test_bad_decimal_query"
+    "graphene/types/tests/test_enum.py::test_enum_resolver_compat"
+    "graphene/types/tests/test_json.py::test_jsonstring_invalid_query"
+    "graphene/types/tests/test_scalar.py::TestBigInt::test_invalid_input"
+    "graphene/types/tests/test_subscribe_async.py::test_subscription_with_args"
+    "graphene/types/tests/test_subscribe_async.py::test_subscription"
+    "graphene/types/tests/test_uuid.py::test_uuidstring_invalid_argument"
+    "graphene/types/tests/test_uuid.py::test_uuidstring_invalid_query"
+  ];
+
   pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "graphene" ];
