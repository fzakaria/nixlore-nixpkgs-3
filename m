From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyopenjtalk-plus: 0.4.1-post9 -> 0.4.1-post11
Date: Tue, 15 Dec 2026 00:06:15 +0000
Message-ID: <602575.patch.be240599de61@nixpkgs.nixlore.dev>
In-Reply-To: <602575@nixpkgs.nixlore.dev>
References: <602575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602575/commits/be240599de61a1c862846d4d3232e533ce3e933c
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215000615.yz5aozHsWMxyAu970xM6_skJEzflsyY8LIEtqjp7p4U@z>

---
 .../pyopenjtalk-plus/default.nix              | 30 +++++++++----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
index d9f224d0acb6..2913c5097425 100644
--- a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchgit,
-  fetchpatch,
   cmake,
   cython,
   numpy,
@@ -20,40 +19,35 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pyopenjtalk-plus";
-  version = "0.4.1-post9";
+  version = "0.4.1-post11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tsukumijima";
     repo = "pyopenjtalk-plus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o/NC8/XBGegpNaVToFmnQRID1XrsEBAuZjjgLxhniyU=";
+    hash = "sha256-rrB5iAU+qsXLfPu+UimdR2HFeNRx/4m4VN3o3SrOFvM=";
     fetchSubmodules = true;
   };
 
   # logic to download these if not present is built in, but won't work in the sandbox, and the files are required for tests
   tsqyomiModelDir = fetchgit {
     url = "https://huggingface.co/tsukumijima/tsqyomi-models";
-    rev = "680596dd2ad2bad59ee5db3741e197cfce79f9b4";
+    rev = "917a89d2c93420d1c43213c1e0232b25f7a6aa5f";
     fetchLFS = true;
-    rootDir = "v4";
-    hash = "sha256-pOUnXml1QlpTthC48DBPb2iziOmAu4/9gb0trGItNTE=";
+    rootDir = "v6";
+    hash = "sha256-qmb0FBZvDZGKUeBzndSAGMI3bJlddnRv61RNYO2uwT0=";
   };
 
   patches = [
     (replaceVars ./tsqyomi_model_dir.patch {
       model_dir = finalAttrs.tsqyomiModelDir;
     })
-    (fetchpatch {
-      name = "fix-cython-3.3.0.patch";
-      url = "https://github.com/tsukumijima/pyopenjtalk-plus/commit/90b644f9e9d397882e6eafe4dcd1843a4fde6a63.patch";
-      includes = [ "tests/test_frontend.py" ];
-      hash = "sha256-Jb7T/bRUHxqwBLwV6xYC/teaFHm5GmqJxA7sCX+oiNI=";
-    })
   ];
 
   postPatch = ''
-    grep -q ${finalAttrs.tsqyomiModelDir.rev} pyopenjtalk/tsqyomi/model.py || (echo "wrong model rev in nix package" && exit 1)
+    grep -q ${finalAttrs.tsqyomiModelDir.rev} pyopenjtalk/tsqyomi/model.py \
+    || (echo "wrong model rev in nix package - see pyopenjtalk/tsqyomi/model.py in source" && exit 1)
   '';
 
   build-system = [
@@ -88,10 +82,14 @@ buildPythonPackage (finalAttrs: {
     export OPEN_JTALK_DICT_DIR=_pyopenjtalk/dictionary
   '';
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+  disabledTestPaths = [
+    # these require the marine extra (not packaged in nix, not necessary for piper)
+    "tests/test_tsqyomi_regression.py::test_deterministic_reading_postprocessing_preserves_protected_user_dictionary"
+    "tests/test_tsqyomi_regression.py::test_deterministic_reading_postprocessing_runs_before_marine"
+  ]
+  ++
     # onnxruntime.capi.onnxruntime_pybind11_state.NotImplemented
-    "tests/test_tsqyomi_regression.py"
-  ];
+    lib.optional (stdenv.hostPlatform.system == "aarch64-linux") "tests/test_tsqyomi_regression.py";
 
   pythonImportsCheck = [ "pyopenjtalk" ];
 
