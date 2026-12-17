From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythia: add a test of the LHAPDF plugin
Date: Thu, 17 Dec 2026 15:26:39 +0000
Message-ID: <603815.patch.1af5d3675451@nixpkgs.nixlore.dev>
In-Reply-To: <603815@nixpkgs.nixlore.dev>
References: <603815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603815/commits/1af5d3675451f371bffd2d595662e93404435c53
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of Pythia's examples, main204 takes its PDF set from LHAPDF, for which
Pythia has to open its plugin. The test compiles it as a program that
only links Pythia: not with the examples' Makefile, which puts Pythia's
lib directory on the run path of the program itself.

Assisted-by: Claude Fable 5.2
---
 pkgs/by-name/py/pythia/package.nix |  3 ++
 pkgs/by-name/py/pythia/tests.nix   | 50 ++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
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
diff --git a/pkgs/by-name/py/pythia/tests.nix b/pkgs/by-name/py/pythia/tests.nix
new file mode 100644
index 000000000000..94e4501f534a
--- /dev/null
+++ b/pkgs/by-name/py/pythia/tests.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  pythia,
+  lhapdf,
+}:
+
+{
+  # Of Pythia's examples, one that takes its PDF set from LHAPDF: Pythia
+  # opens its LHAPDF plugin for that at run time, by file name alone.
+  lhapdf-plugin = stdenv.mkDerivation {
+    name = "${pythia.name}-test-lhapdf-plugin";
+
+    inherit (pythia) src;
+
+    buildInputs = [ pythia ];
+    nativeCheckInputs = [ lhapdf.pdf_sets.CT14qed_proton ];
+
+    prePatch = ''
+      cd examples
+    '';
+
+    # Not with the examples' Makefile, which puts Pythia's lib directory on
+    # the run path of the program itself: a program that only links Pythia
+    # has to find the plugin too.
+    buildPhase = ''
+      runHook preBuild
+
+      $CXX main204.cc -o main204 -lpythia8
+
+      runHook postBuild
+    '';
+
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+
+      ./main204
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
