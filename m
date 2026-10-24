From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.selfies: make dataset test skips platform-independent
Date: Sat, 24 Oct 2026 10:51:40 +0000
Message-ID: <578277.patch.73b489030d82@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/73b489030d8227a41fe5e2d15e3a5b67d0c0a250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Mistral 5 Flash)
---
 .../python-modules/selfies/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
index 2bcad56a7fcc..260555ac1481 100644
--- a/pkgs/development/python-modules/selfies/default.nix
+++ b/pkgs/development/python-modules/selfies/default.nix
@@ -28,10 +28,19 @@ buildPythonPackage (finalAttrs: {
     rdkit
   ];
 
+  postPatch =
+    # Use dataset names as test IDs, as glob order differs between platforms
+    ''
+      substituteInPlace tests/test_on_datasets.py \
+        --replace-fail \
+          '@pytest.mark.parametrize("test_path", datasets)' \
+          '@pytest.mark.parametrize("test_path", datasets, ids=lambda path: path.stem)'
+    '';
+
   disabledTestPaths = [
-    # AssertionError: roundtrip of large macrocycles fails (since rdkit 2026.09)
-    "tests/test_on_datasets.py::test_roundtrip_translation[test_path4]"
-    "tests/test_on_datasets.py::test_roundtrip_translation[test_path8]"
+    # AssertionError with RDKit 2026.09's new ring finder:
+    # https://github.com/the-matter-lab/selfies/pull/139
+    "tests/test_on_datasets.py::test_roundtrip_translation[hiv]"
   ];
 
   pythonImportsCheck = [ "selfies" ];
