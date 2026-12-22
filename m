From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fastbencode: enable tests
Date: Tue, 22 Dec 2026 20:07:18 +0000
Message-ID: <606102.patch.1593c6f41a59@nixpkgs.nixlore.dev>
In-Reply-To: <606102@nixpkgs.nixlore.dev>
References: <606102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606102/commits/1593c6f41a59e91824506a30017d50198f7cf6b4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222200718.sA2kc2QicWje4-q4MnZKP7fM9YfGMTk8VO7bgF81gvY@z>

---
 .../python-modules/fastbencode/default.nix            | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
index 60a1751bb596..7abd1d590fb2 100644
--- a/pkgs/development/python-modules/fastbencode/default.nix
+++ b/pkgs/development/python-modules/fastbencode/default.nix
@@ -7,7 +7,7 @@
   rustPlatform,
   setuptools,
   setuptools-rust,
-  python,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -40,10 +40,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fastbencode" ];
 
-  checkPhase = ''
-    runHook preCheck
-    ${python.interpreter} -m unittest tests.test_suite
-    runHook postCheck
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  # Avoid shadowing the installed package, which has the compiled extension
+  preCheck = ''
+    rm -r fastbencode
   '';
 
   meta = {
