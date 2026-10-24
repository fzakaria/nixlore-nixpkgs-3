From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.rdkit: actually run the test suite
Date: Sat, 24 Oct 2026 10:51:36 +0000
Message-ID: <578277.patch.3eea38711825@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/3eea387118259c28e6939fa32f416f72fa712a1e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous checkPhase invoked a test list that was removed upstream
long ago and silently did nothing. Register the tests with ctest and run
them against the installed package.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/rdkit/default.nix          | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index b26aa13630b6..eba2654d7e90 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -17,6 +17,9 @@
   numpy,
   pandas,
   pillow,
+
+  # tests
+  pytest,
 }:
 let
   external = {
@@ -89,7 +92,7 @@ buildPythonPackage (finalAttrs: {
 
   unpackPhase = ''
     cp -r $src/* .
-    find . -type d -exec chmod +w {} +
+    chmod -R u+w .
 
     mkdir External/AvalonTools/avalon
     # In buildPhase, CMake patches the file in this directory
@@ -148,6 +151,8 @@ buildPythonPackage (finalAttrs: {
   hardeningDisable = [ "format" ]; # required by yaehmop
 
   cmakeFlags = [
+    # Register the tests with ctest (the cmake hook disables it, as `doCheck` is false for python packages)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doInstallCheck)
     (lib.cmakeBool "Boost_NO_BOOST_CMAKE" true)
     (lib.cmakeBool "Boost_NO_SYSTEM_PATHS" true)
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true) # fails to find libs in pythonImportsCheckPhase otherwise
@@ -184,11 +189,27 @@ buildPythonPackage (finalAttrs: {
     echo "nix" > "$distInfo/INSTALLER"
   '';
 
+  nativeCheckInputs = [ pytest ];
+
+  disabledCtests = [
+    # Drawing coordinates depend on the text rendering of the legend
+    "moldraw2DTestCatch"
+    # Runs pytest on the source tree, which shadows the installed (compiled) package
+    "pythonSourceTests"
+  ];
+
+  # Run the C++ and Python test suites through ctest, against the installed package
   checkPhase = ''
+    runHook preCheck
+
     export QT_QPA_PLATFORM='offscreen'
     export RDBASE=$(realpath ..)
     export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
-    (cd $RDBASE/rdkit/Chem && python $RDBASE/rdkit/TestRunner.py test_list.py)
+    export LD_LIBRARY_PATH="$out/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+    export DYLD_LIBRARY_PATH="$out/lib''${DYLD_LIBRARY_PATH:+:$DYLD_LIBRARY_PATH}"
+    ctest --output-on-failure -j $NIX_BUILD_CORES -E "^(${lib.concatStringsSep "|" finalAttrs.disabledCtests})$"
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [
