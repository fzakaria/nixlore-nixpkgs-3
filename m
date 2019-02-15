From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Be able to generate Python environments with runtime manylinux1 support
Date: Fri, 15 Feb 2019 09:37:13 +0000
Message-ID: <55812.patch.728e17bfd1f2@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812/commits/728e17bfd1f20477e5f595130d2da7423a4c9a54
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix     | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4951ae4499f8..aca8492e0826 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -46,6 +46,10 @@
 # Skip wrapping of python programs altogether
 , dontWrapPythonPrograms ? false
 
+# Enable manylinux1 support in generated binaries, by providing the
+# libraries listed in PEP 513 in LD_LIBRARY_PATH
+, manylinux1 ? false
+
 # Remove bytecode from bin folder.
 # When a Python script has the extension `.py`, bytecode is generated
 # Typically, executables in bin have no extension, so no bytecode is generated.
@@ -67,7 +71,7 @@ then throw "${name} not supported for interpreter ${python.executable}"
 else
 
 let self = toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
-    "disabled" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts"
+    "disabled" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "makeWrapperArgs"
   ] // {
 
   name = namePrefix + name;
@@ -92,6 +96,12 @@ let self = toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attr
   doInstallCheck = doCheck;
   installCheckInputs = checkInputs;
 
+  makeWrapperArgs = makeWrapperArgs ++ (lib.optionals manylinux1 [
+    "--set"
+    "LD_LIBRARY_PATH"
+    (lib.makeLibraryPath [(lib.callPackage ./manylinux1.nix {}).package])
+  ]);
+
   postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
     wrapPythonPrograms
   '' + lib.optionalString removeBinBytecode ''
