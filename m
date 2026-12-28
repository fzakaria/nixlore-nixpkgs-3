From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] python3Packages.nvmath-python: 1.0.0 -> 1.1.0
Date: Mon, 28 Dec 2026 03:58:40 +0000
Message-ID: <608339.patch.970a6ecd94fe@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/970a6ecd94fe174c601a81880eb3b2258089430d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035840.k4u0j82wQXeM71Dj8r9OEecX3TNiwoid1IoHWn07doI@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/nvmath-python/default.nix  | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
index b0650bdd5aaf..8f54b0270057 100644
--- a/pkgs/development/python-modules/nvmath-python/default.nix
+++ b/pkgs/development/python-modules/nvmath-python/default.nix
@@ -8,7 +8,6 @@
   cudaPackages,
   cython,
   setuptools,
-  tomli,
 
   # dependencies
   cuda-bindings,
@@ -21,29 +20,28 @@
 
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "nvmath-python";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvmath-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RpgEX6IFBw35TED3mb8ibLc0o15ciMNwX+LuIrlClqg=";
+    hash = "sha256-hCbOJNAabQJoaqKryvqjXLFLUgAT2We3fdZ5dC4mYak=";
   };
 
   postPatch = ''
-    # FIX:
-    # > ERROR Unmet dependencies (checked against /nix/store/XXX-python3-3.14.6/bin/python3.14):
-    # >       cuda-toolkit[cudart,nvcc]<14,>=13.1
-    # >             wanted: <14,>=13.1
-    # >              found: not installed
-    sed -i '/cuda-toolkit/d' pyproject.toml
+    substituteInPlace pyproject.toml \
+      --replace-fail '"cuda-toolkit[cudart,nvcc] >=13.1,<14",' ""
+  '';
+
+  preConfigure = ''
+    export BUILD_NPROC="$NIX_BUILD_CORES"
   '';
 
   build-system = [
     cython
     setuptools
-    tomli
   ];
 
   dependencies = [
@@ -68,6 +66,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   meta = {
     description = "NVIDIA Math Libraries for the Python Ecosystem";
     homepage = "https://pypi.org/project/nvmath-python";
+    changelog = "https://docs.nvidia.com/cuda/nvmath-python/${finalAttrs.version}/release-notes.html";
     license = with lib.licenses; [ asl20 ];
     maintainers = with lib.maintainers; [ eljamm ];
     teams = with lib.teams; [
