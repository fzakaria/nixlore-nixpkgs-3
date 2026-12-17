From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythia: add a test of the LHAPDF plugin
Date: Thu, 17 Dec 2026 15:26:39 +0000
Message-ID: <603815.patch.09b0ffab2bfa@nixpkgs.nixlore.dev>
In-Reply-To: <603815@nixpkgs.nixlore.dev>
References: <603815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603815/commits/09b0ffab2bfac6de4a2f8ba2c8af8ff244acfabf
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A program linked against Pythia alone sets up a process with a PDF set
of LHAPDF, for which Pythia has to open its plugin.

Assisted-by: Claude Fable 5.2
---
 pkgs/by-name/py/pythia/package.nix           |  3 ++
 pkgs/by-name/py/pythia/test-lhapdf-plugin.cc | 13 ++++++
 pkgs/by-name/py/pythia/tests.nix             | 44 ++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/py/pythia/test-lhapdf-plugin.cc
 create mode 100644 pkgs/by-name/py/pythia/tests.nix

diff --git a/pkgs/by-name/py/pythia/package.nix b/pkgs/by-name/py/pythia/package.nix
index 60adcd900a66..8b94cac9d489 100644
--- a/pkgs/by-name/py/pythia/package.nix
+++ b/pkgs/by-name/py/pythia/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   bashNonInteractive,
+  callPackage,
   fetchurl,
   boost,
   fastjet,
@@ -72,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --add-rpath "$out/lib" "$out/lib/libpythia8.so"
   '';
 
+  passthru.tests = callPackage ./tests.nix { pythia = finalAttrs.finalPackage; };
+
   meta = {
     description = "Program for the generation of high-energy physics events";
     mainProgram = "pythia8-config";
diff --git a/pkgs/by-name/py/pythia/test-lhapdf-plugin.cc b/pkgs/by-name/py/pythia/test-lhapdf-plugin.cc
new file mode 100644
index 000000000000..347147fceb3c
--- /dev/null
+++ b/pkgs/by-name/py/pythia/test-lhapdf-plugin.cc
@@ -0,0 +1,13 @@
+// Set up a process with a PDF set of LHAPDF. Pythia reads those through
+// its LHAPDF plugin, a library it opens at run time.
+
+#include "Pythia8/Pythia.h"
+
+int main() {
+  Pythia8::Pythia pythia;
+  pythia.readString("PDF:pSet = LHAPDF6:cteq6l1");
+  pythia.readString("HardQCD:all = on");
+  pythia.readString("PhaseSpace:pTHatMin = 20.");
+  // the initialisation fails if the PDF set could not be set up
+  return pythia.init() ? 0 : 1;
+}
diff --git a/pkgs/by-name/py/pythia/tests.nix b/pkgs/by-name/py/pythia/tests.nix
new file mode 100644
index 000000000000..557c180916c2
--- /dev/null
+++ b/pkgs/by-name/py/pythia/tests.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  pythia,
+  lhapdf,
+}:
+
+{
+  # A program that links Pythia alone has to find the LHAPDF plugin, which
+  # Pythia opens by file name once a PDF set of LHAPDF is asked for.
+  lhapdf-plugin = stdenv.mkDerivation {
+    name = "${pythia.name}-test-lhapdf-plugin";
+
+    src = ./test-lhapdf-plugin.cc;
+    dontUnpack = true;
+
+    buildInputs = [ pythia ];
+    nativeCheckInputs = [ lhapdf.pdf_sets.cteq6l1 ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      $CXX "$src" -o test-lhapdf-plugin -lpythia8
+
+      runHook postBuild
+    '';
+
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+
+      ./test-lhapdf-plugin
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      touch "$out"
+
+      runHook postInstall
+    '';
+  };
+}
