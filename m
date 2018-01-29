From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Fetch from GitHub instead
Date: Mon, 29 Jan 2018 10:56:39 +0000
Message-ID: <34379.patch.d4d86923b405@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/d4d86923b4054a656ceb5ba474f0483a6d135d34
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../profiling/pyprof2calltree/default.nix     | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
index a07339d5486d..b2497633a680 100644
--- a/pkgs/development/tools/profiling/pyprof2calltree/default.nix
+++ b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
@@ -1,22 +1,18 @@
-{ lib, buildPythonApplication, fetchPypi, setuptools, python }:
+{ lib, buildPythonApplication, fetchFromGitHub }:
 
 buildPythonApplication rec {
   pname = "pyprof2calltree";
   version = "1.4.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
+  # Fetch from GitHub because the PyPi packaged version does not
+  # include all test files.
+  src = fetchFromGitHub {
+    owner = "pwaller";
+    repo = "pyprof2calltree";
+    rev = "v" + version;
+    sha256 = "0i0a895zal193cpvzbv68fch606g4ik27rvzbby3vxk61zlxfqy5";
   };
 
-  # Check disabled because of upstream packaging bug
-  # https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164498796
-  # checkInputs = [ setuptools ];
-  # checkPhase = ''
-  #   ${python.interpreter} -m unittest discover -s test
-  # '';
-  doCheck = false;
-
   meta = with lib; {
     description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
     homepage = https://pypi.python.org/pypi/pyprof2calltree/;
