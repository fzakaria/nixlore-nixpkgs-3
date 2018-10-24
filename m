From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] wip
Date: Wed, 24 Oct 2018 17:26:18 +0000
Message-ID: <49055.patch.26e7da2e993a@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/26e7da2e993a91d8fc6f0364d11ea874ae77e639
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyarrow/default.nix         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 9b7c2a4230f8..a9322de8bde7 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -29,6 +29,16 @@ buildPythonPackage rec {
 
     # fix the hardcoded value
     substituteInPlace cmake_modules/FindParquet.cmake --replace 'set(PARQUET_ABI_VERSION "1.0.0")' 'set(PARQUET_ABI_VERSION "${_parquet-cpp.version}")'
+
+cp pyarrow/__init__.py pyarrow/__init__.py.bak
+cat >pyarrow/__init__.py <<EOF
+import sys
+print(sys.path)
+import os
+os.getcwd()
+
+EOF
+cat pyarrow/__init__.py.bak >> pyarrow/__init__.py
   '';
 
   preCheck = ''
@@ -57,6 +67,14 @@ cat nix_run_setup
 
   installCheckPhase = ''
     runHook preCheck
+cat >test.py <<EOF
+print(1)
+import pyarrow
+print(2)
+import pyarrow.lib
+print(3)
+EOF
+    ${python.interpreter} test.py
     ${python.interpreter} setup.py test
     runHook postCheck
   '';
