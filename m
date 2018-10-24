From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] test
Date: Wed, 24 Oct 2018 17:26:21 +0000
Message-ID: <49055.patch.ef27c22a5e9e@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/ef27c22a5e9e560d68ef00f79f921c40fa9b99be
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyarrow/default.nix        | 53 ++-----------------
 1 file changed, 3 insertions(+), 50 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 8f6ab3d2f1cf..48bd7660d06d 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -29,17 +29,6 @@ buildPythonPackage rec {
 
     # fix the hardcoded value
     substituteInPlace cmake_modules/FindParquet.cmake --replace 'set(PARQUET_ABI_VERSION "1.0.0")' 'set(PARQUET_ABI_VERSION "${_parquet-cpp.version}")'
-
-cp pyarrow/__init__.py pyarrow/__init__.py.bak
-cat >pyarrow/__init__.py <<EOF
-import sys
-import os
-os.getcwd()
-print("sys.path.pop(0) {}".format(sys.path.pop(0)))
-print(sys.path)
-from .lib import cpu_count, set_cpu_count
-EOF
-cat pyarrow/__init__.py.bak >> pyarrow/__init__.py
   '';
 
   preCheck = ''
@@ -60,44 +49,8 @@ cat pyarrow/__init__.py.bak >> pyarrow/__init__.py
     rm pyarrow/tests/deserialize_buffer.py
     substituteInPlace pyarrow/tests/test_feather.py --replace "test_deserialize_buffer_in_different_process" "_disabled"
 
-set -x
-env
-pwd
-cat nix_run_setup
-find "$out" -print0 | xargs -0 touch -t 7001010000
-ls -laR "$out"
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-echo -------------------------------------
-#rm pyarrow/__init__.py
-find . -print0 | xargs -0 touch -t 7001010000
-ls -laR .
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-cat >test.py <<EOF
-import sys
-print("test.py: sys.path.pop(0) {}".format(sys.path.pop(0)))
-print(1)
-import pyarrow
-print(2)
-#import pyarrow.lib
-#print(3)
-EOF
-    ${python.interpreter} test.py
-    ${python.interpreter} setup.py test
-    runHook postCheck
+    # remove $out from PYTHON_PATH
+    sed -i '1iimport sys; sys.path.pop(0)' nix_run_setup
   '';
 
   ARROW_HOME = _arrow-cpp;
@@ -109,7 +62,7 @@ EOF
     description = "A cross-language development platform for in-memory data";
     homepage = https://arrow.apache.org/;
     license = lib.licenses.asl20;
-    platforms = platforms.darwin;
+    platforms = platforms.unix;
     maintainers = with lib.maintainers; [ veprbl ];
   };
 }
