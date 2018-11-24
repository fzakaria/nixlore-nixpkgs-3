From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sage: add some flexibility to the test runner
Date: Sat, 24 Nov 2018 21:58:08 +0000
Message-ID: <50998.patch.e28a8ed28786@nixpkgs.nixlore.dev>
In-Reply-To: <50998@nixpkgs.nixlore.dev>
References: <50998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50998/commits/e28a8ed2878633c7f4e343a6dff6d6a6a4ce2d4d
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it possible to run individual tests. This is very useful while
git-bisecting.
---
 .../science/math/sage/sage-tests.nix          | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-tests.nix b/pkgs/applications/science/math/sage/sage-tests.nix
index fdaf32a88ab3..feccf75a7acb 100644
--- a/pkgs/applications/science/math/sage/sage-tests.nix
+++ b/pkgs/applications/science/math/sage/sage-tests.nix
@@ -1,15 +1,30 @@
 { stdenv
+, lib
 , sage-with-env
 , makeWrapper
+, files ? null # "null" means run all tests
+, longTests ? true # run tests marked as "long time"
 }:
 
+# for a quick test of some source files:
+# nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/misc/cython.py" ];}'
+
+let
+  src = sage-with-env.env.lib.src;
+  runAllTests = files == null;
+  testArgs = if runAllTests then "--all" else testFileList;
+  patienceSpecifier = if longTests then "--long" else "";
+  relpathToArg = relpath: lib.escapeShellArg "${src}/${relpath}"; # paths need to be absolute
+  testFileList = lib.concatStringsSep " " (map relpathToArg files);
+in
 stdenv.mkDerivation rec {
   version = src.version;
   name = "sage-tests-${version}";
-  src = sage-with-env.env.lib.src;
+  inherit src;
 
   buildInputs = [
     makeWrapper
+    sage-with-env
   ];
 
   unpackPhase = "#do nothing";
@@ -31,6 +46,6 @@ stdenv.mkDerivation rec {
     mkdir -p "$HOME"
 
     # "--long" tests are in the order of 1h, without "--long" its 1/2h
-    "$out/bin/sage" -t --nthreads "$NIX_BUILD_CORES" --optional=sage --long --all
+    "sage" -t --nthreads "$NIX_BUILD_CORES" --optional=sage ${patienceSpecifier} ${testArgs}
   '';
 }
