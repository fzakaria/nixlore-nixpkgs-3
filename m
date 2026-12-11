From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] toppra: update cmake / boost::python
Date: Fri, 11 Dec 2026 15:23:22 +0000
Message-ID: <600851.patch.350fde87a9c0@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/350fde87a9c00285f2bc2ea1aeebcc335fa03554
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152322.KIym5trM9FSpVd0xVaoN5Zt7kfCoGTp9XITKt_jb-OE@z>

---
 pkgs/by-name/to/toppra/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toppra/package.nix b/pkgs/by-name/to/toppra/package.nix
index 77a40669c4e3..8816bef882e1 100644
--- a/pkgs/by-name/to/toppra/package.nix
+++ b/pkgs/by-name/to/toppra/package.nix
@@ -35,9 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   # /build/source/toppra/toppra/cpp/toppra_int.cpython-313-x86_64-linux-gnu.so:
   # No such file or directory
   postPatch = ''
-    substituteInPlace bindings/CMakeLists.txt --replace-fail \
-      "LIBRARY_OUTPUT_DIRECTORY $""{TOPPRA_PYTHON_SOURCE_DIR}" \
-      "LIBRARY_OUTPUT_DIRECTORY $""{CMAKE_CURRENT_BINARY_DIR}"
+    substituteInPlace bindings/CMakeLists.txt \
+      --replace-fail \
+        "python$""{PYTHON_VERSION}" \
+        "python" \
+      --replace-fail \
+        "LIBRARY_OUTPUT_DIRECTORY $""{TOPPRA_PYTHON_SOURCE_DIR}" \
+        "LIBRARY_OUTPUT_DIRECTORY $""{CMAKE_CURRENT_BINARY_DIR}"
   '';
 
   nativeBuildInputs = [
@@ -67,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "OPT_MSGPACK" true)
     (lib.cmakeBool "PYTHON_BINDINGS" true)
+    (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0167" "NEW") # dont use FindBoost.cmake
     (lib.cmakeFeature "PYTHON_VERSION" (lib.versions.majorMinor python3Packages.python.version))
   ];
 
