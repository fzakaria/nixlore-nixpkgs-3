From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.chromadb: fix tests with pytest 9
Date: Fri, 25 Dec 2026 01:09:08 +0000
Message-ID: <607096.patch.8573b33b29ca@nixpkgs.nixlore.dev>
In-Reply-To: <607096@nixpkgs.nixlore.dev>
References: <607096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607096/commits/8573b33b29cad077d76641247756a8cf854afd6d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop unsupported pytest 9 nodeid mutation.

Assisted-by: Devin SWE-2.1
---
 .../python-modules/chromadb/default.nix       | 10 ++++++---
 .../chromadb/pytest-9-nodeid.patch            | 22 +++++++++++++++++++
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/chromadb/pytest-9-nodeid.patch

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 3597186ad0b4..61ec40bbd168 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -82,6 +82,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-b7YwZGsqPT58b8aArZMwJs1r7CRttjvn2wF/+yL6Ytg=";
   };
 
+  patches = [
+    ./pytest-9-nodeid.patch
+  ];
+
   # Can't use fetchFromGitHub as the build expects a zipfile
   swagger-ui = fetchurl {
     url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.22.0.zip";
@@ -267,9 +271,9 @@ buildPythonPackage (finalAttrs: {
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
