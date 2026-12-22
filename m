From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.typed-argparse: 0.3.1-unstable-2025-05-09 -> 0.3.1-unstable-2026-10-27
Date: Tue, 22 Dec 2026 17:29:49 +0000
Message-ID: <606045.patch.c4abb9495520@nixpkgs.nixlore.dev>
In-Reply-To: <606045@nixpkgs.nixlore.dev>
References: <606045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606045/commits/c4abb949552005a8d78abe710867a0aa86ff64eb
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typed-argparse/typed-argparse/compare/989887701c5b4e8c835fac60d6124a9efa557e6f...ab4fd98dea5bf7a775a94cb09dc9c620ff6ae678
---
 .../python-modules/typed-argparse/default.nix   | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
index eff4f239f088..1caf371c25e7 100644
--- a/pkgs/development/python-modules/typed-argparse/default.nix
+++ b/pkgs/development/python-modules/typed-argparse/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonAtLeast,
-  setuptools,
+  hatchling,
   typing-extensions,
   pytestCheckHook,
   pytest-cov-stub,
@@ -17,21 +17,28 @@ buildPythonPackage (finalAttrs: {
   # which is linked from a badge on the project homepage.
   # https://pypi.org/project/typed-argparse/
   # https://typed-argparse.github.io/typed-argparse/
-  version = "0.3.1-unstable-2025-05-09";
+  version = "0.3.1-unstable-2026-10-27";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "typed-argparse";
     repo = "typed-argparse";
-    rev = "989887701c5b4e8c835fac60d6124a9efa557e6f";
-    hash = "sha256-RgOHIjODBacZdUMCrazZxhQerHtZrNO0BBXPkWPN47o=";
+    rev = "ab4fd98dea5bf7a775a94cb09dc9c620ff6ae678";
+    hash = "sha256-YbRPCnuwhvQlBilZ2XQMo2V3Nb+1sFhl4UReF6UWUQk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ typing-extensions ];
 
+  # Upstream wants hatchling at exactly 1.32.0, while Nixpkgs is (at time of
+  # writing) on 1.33.0 and seems to build this package without any problems.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+        --replace-fail "'hatchling==1.32.0'" "'hatchling>=1.32.0'"
+  '';
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
