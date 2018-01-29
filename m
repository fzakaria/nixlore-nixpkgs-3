From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Try workaround to make tests work (not successful yet)
Date: Mon, 29 Jan 2018 10:56:37 +0000
Message-ID: <34379.patch.b6bd9c12168f@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/b6bd9c12168f36604214672a689c49f53640b578
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/profiling/pyprof2calltree/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
index a4d83b7f0fbc..8f47eb71911e 100644
--- a/pkgs/development/tools/profiling/pyprof2calltree/default.nix
+++ b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchPypi }:
+{ lib, buildPythonApplication, fetchPypi, setuptools, python }:
 
 buildPythonApplication rec {
   pname = "pyprof2calltree";
@@ -9,7 +9,11 @@ buildPythonApplication rec {
     sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
   };
 
-  doCheck = false;
+  checkInputs = [ setuptools ];
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s test
+  '';
+#  doCheck = false;
 
   meta = with lib; {
     description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
