From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.rdkit: install a minimal dist-info
Date: Sat, 24 Oct 2026 10:51:34 +0000
Message-ID: <578277.patch.9ea872df1cd0@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/9ea872df1cd09e37fee09278368225b2c51b6e07
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake build does not install any .dist-info directory, so packages
declaring `rdkit` as a dependency fail pythonRuntimeDepsCheck.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/rdkit/default.nix          | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 414b63f258f8..7db430f3fe31 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -64,14 +64,15 @@ let
   };
   boost' = boost.override { enableNumpy = true; };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rdkit";
   version = "2025.03.6";
   pyproject = false;
+  __structuredAttrs = true;
 
   src =
     let
-      versionTag = lib.replaceStrings [ "." ] [ "_" ] version;
+      versionTag = lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
     in
     fetchFromGitHub {
       owner = "rdkit";
@@ -173,6 +174,19 @@ buildPythonPackage rec {
     (lib.cmakeFeature "coordgen_DIR" "${coordgenlibs}/lib/cmake")
   ];
 
+  # The CMake build does not produce any .dist-info, which makes the runtime dependency check of
+  # reverse dependencies fail. Install a minimal one so that `importlib.metadata` finds rdkit.
+  postInstall = ''
+    distInfo="$out/${python.sitePackages}/rdkit-${finalAttrs.version}.dist-info"
+    mkdir -p "$distInfo"
+    cat > "$distInfo/METADATA" <<EOF
+    Metadata-Version: 2.1
+    Name: rdkit
+    Version: ${finalAttrs.version}
+    EOF
+    echo "nix" > "$distInfo/INSTALLER"
+  '';
+
   checkPhase = ''
     export QT_QPA_PLATFORM='offscreen'
     export RDBASE=$(realpath ..)
@@ -195,6 +209,6 @@ buildPythonPackage rec {
     ];
     license = lib.licenses.bsd3;
     homepage = "https://www.rdkit.org";
-    changelog = "https://github.com/rdkit/rdkit/releases/tag/${src.tag}";
+    changelog = "https://github.com/rdkit/rdkit/releases/tag/${finalAttrs.src.tag}";
   };
-}
+})
