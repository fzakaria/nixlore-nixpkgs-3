From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] python3Packages.warp-nn: 0.4.1 -> 0.5.0
Date: Mon, 28 Dec 2026 03:58:39 +0000
Message-ID: <608339.patch.4231e5f8b66d@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/4231e5f8b66d8b1825470d338a588a6ac5ad10e3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035839._1R8odFjizuDd4kblL34ojcE-xcj3kfa1p3fuWn_WtI@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/warp-nn/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/warp-nn/default.nix b/pkgs/development/python-modules/warp-nn/default.nix
index 1e17abb7f258..31e7bc08e40f 100644
--- a/pkgs/development/python-modules/warp-nn/default.nix
+++ b/pkgs/development/python-modules/warp-nn/default.nix
@@ -11,6 +11,7 @@
   warp-lang,
 
   # tests
+  gitMinimal,
   hypothesis,
   pytestCheckHook,
   torch,
@@ -19,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "warp-nn";
-  version = "0.4.1";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp-nn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6wFjPbIQKVupoZu5udMNelUnmQ2VeYykeDiWjoZTBjM=";
+    hash = "sha256-3cKLPZx+liVzUMvDIC17rcA7PmW7YOPGbqEfEuHzx1Y=";
   };
 
   build-system = [
@@ -40,12 +41,19 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "warp_nn" ];
 
   nativeCheckInputs = [
+    gitMinimal
     hypothesis
     pytestCheckHook
     torch
     writableTmpDirAsHomeHook
   ];
 
+  preCheck = ''
+    git init -q
+    git add warp_nn
+    git -c user.name=tests -c user.email=tests@example.invalid commit -qm baseline
+  '';
+
   disabledTests = [
     # AssertionError: Arrays are not equal
     "test_boundary_gradients"
@@ -56,9 +64,6 @@ buildPythonPackage (finalAttrs: {
 
     # AssertionError: Not equal to tolerance rtol=0.005, atol=1e-06
     "test_extreme_values[cpu-float16-none]"
-
-    # Requires a git repository
-    "test_main_baseline_twice"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isAarch64 [
