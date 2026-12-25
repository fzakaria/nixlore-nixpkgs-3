From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chromadb: fix tests with pytest 9
Date: Fri, 25 Dec 2026 22:10:44 +0000
Message-ID: <607414.patch.80d12c59f303@nixpkgs.nixlore.dev>
In-Reply-To: <607414@nixpkgs.nixlore.dev>
References: <607414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607414/commits/80d12c59f3036e1fd899d83d918e41adc49248b8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop unsupported pytest 9 nodeid mutation.

Assisted-by: Devin SWE-2.1
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ve/vectorcode/package.nix        |  1 +
 .../python-modules/chromadb/default.nix       | 11 +++++++---
 .../chromadb/pytest-9-nodeid.patch            | 22 +++++++++++++++++++
 3 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/chromadb/pytest-9-nodeid.patch

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index f2027eab411e..4071177b66c4 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -31,6 +31,7 @@ let
           hash = "sha256-lHRBXJa/OFNf4x7afEJw9XcuDveTBIy3XpQ3+19JXn4=";
         };
         pythonRelaxDeps = [ "chroma-hnswlib" ];
+        patches = [ ];
         postPatch = null;
         build-system = with self; [
           setuptools
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 3597186ad0b4..8a1661d89b8d 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -82,6 +82,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-b7YwZGsqPT58b8aArZMwJs1r7CRttjvn2wF/+yL6Ytg=";
   };
 
+  # conftest.py changes item_nodeid after the fact which is incompatible with pytest 9
+  patches = [
+    ./pytest-9-nodeid.patch
+  ];
+
   # Can't use fetchFromGitHub as the build expects a zipfile
   swagger-ui = fetchurl {
     url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.22.0.zip";
@@ -267,9 +272,9 @@ buildPythonPackage (finalAttrs: {
     "chromadb/test/test_client.py::test_http_client[async_client]"
 
     # ValueError: Could not connect to a Chroma server.
-    "chromadb/test/property/test_add_mcmr.py::test_add_small[single-region]"
-    "chromadb/test/property/test_add_mcmr.py::test_add_medium[single-region]"
-    "chromadb/test/property/test_add_mcmr.py::test_add_large[single-region]"
+    "chromadb/test/property/test_add_mcmr.py::test_add_small"
+    "chromadb/test/property/test_add_mcmr.py::test_add_medium"
+    "chromadb/test/property/test_add_mcmr.py::test_add_large"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/chromadb/pytest-9-nodeid.patch b/pkgs/development/python-modules/chromadb/pytest-9-nodeid.patch
new file mode 100644
index 000000000000..d00c6cad715a
--- /dev/null
+++ b/pkgs/development/python-modules/chromadb/pytest-9-nodeid.patch
@@ -0,0 +1,22 @@
+--- a/chromadb/test/conftest.py
++++ b/chromadb/test/conftest.py
+@@ -1033,19 +1033,6 @@
+ test_with_multi_region = multi_region_test
+ 
+ 
+-def pytest_itemcollected(item: pytest.Item) -> None:
+-    """Modify test names to show database type"""
+-    if hasattr(item, "iter_markers"):
+-        for marker in item.iter_markers():
+-            if marker.name == "test_with_multi_region":
+-                # Add multi-region suffix to test node ID
+-                suffix = "[multi-region]" if MULTI_REGION_ENABLED else "[single-region]"
+-                item._nodeid = f"{item._nodeid}{suffix}"
+-                break
+-        else:
+-            # No multi-region marker, show single-region
+-            item._nodeid = f"{item._nodeid}[single-region]"
+-
+ 
+ @pytest.fixture(scope="function")
+ def http_client(
