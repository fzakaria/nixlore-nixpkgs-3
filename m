From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.triton: cleanup
Date: Mon, 28 Dec 2026 16:31:08 +0000
Message-ID: <608562.patch.46a19f3e6869@nixpkgs.nixlore.dev>
In-Reply-To: <608562@nixpkgs.nixlore.dev>
References: <608562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608562/commits/46a19f3e6869f8d844400731064396701385677b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triton/default.nix         | 30 +++++++++----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 5ca230d08995..c34806f9c895 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -86,21 +86,12 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   ];
 
   postPatch =
-    # Allow CMake 4
-    # Upstream issue: https://github.com/triton-lang/triton/issues/8245
-    ''
-      substituteInPlace pyproject.toml \
-        --replace-fail "cmake>=3.20,<4.0" "cmake>=3.20"
-    ''
-    # Upstream pins nanobind to an exact version
-    + ''
-      substituteInPlace pyproject.toml \
-        --replace-fail '"nanobind==2.10.2"' '"nanobind"'
-    ''
     # Avoid downloading dependencies remove any downloads
-    + ''
+    ''
       substituteInPlace setup.py \
-        --replace-fail 'yield ("triton.profiler", "third_party/proton/proton")' 'pass'
+        --replace-fail \
+          'yield ("triton.profiler", "third_party/proton/proton")' \
+          'pass'
     ''
     # `is_git_repo` shells out to `git`, which is absent from the sandbox, and only
     # handles `CalledProcessError`. Upstream already tolerates a missing `git` at the
@@ -158,15 +149,22 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
           '"${lib.getLib cudaPackages.libcublas}/lib/libcublas.so"'
     '';
 
+  pythonRelaxBuildSystem = [
+    # Allow CMake 4
+    # Upstream issue: https://github.com/triton-lang/triton/issues/8245
+    "cmake"
+
+    # Upstream pins nanobind to an exact version
+    "nanobind"
+  ];
   build-system = [
+    cmake
     nanobind
+    ninja
     setuptools
   ];
 
   nativeBuildInputs = [
-    cmake
-    ninja
-
     # Note for future:
     # These *probably* should go in depsTargetTarget
     # ...but we cannot test cross right now anyway
