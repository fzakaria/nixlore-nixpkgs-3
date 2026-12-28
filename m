From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.17.0 -> 1.18.2
Date: Mon, 28 Dec 2026 03:50:12 +0000
Message-ID: <608334.patch.b6540713fd53@nixpkgs.nixlore.dev>
In-Reply-To: <608334@nixpkgs.nixlore.dev>
References: <608334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608334/commits/b6540713fd5311db2a2beb8b8aeff4cba1c6a8fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.17.0...1.18.2

Changelog: https://github.com/tox-dev/turbohtml/blob/1.18.2/docs/changelog.rst
---
 .../python-modules/turbohtml/default.nix            | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 97f53c37dad2..e1ee8e7bd1d3 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -16,6 +16,7 @@
   pytest-mock,
   pytestCheckHook,
   python-sbom,
+  python-sbom-backend,
   tenacity,
   tinycss2,
 }:
@@ -30,14 +31,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.17.0";
+  version = "1.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-R8eQ8J1I+Z2hzzuUhfqe/HMwaGacpv3eJ/fEbChPFPk=";
+    hash = "sha256-RW5Dk28zx2jgC+4ymagc5HZZFcQJpJfWymGxc+zmF/Q=";
   };
 
   postPatch = ''
@@ -45,20 +46,22 @@ buildPythonPackage (finalAttrs: {
     ln -s ${html5lib-tests} tests/html5lib-tests
 
     patchShebangs tools
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," ""
   '';
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
 
+  pythonRemoveBuildSystem = [
+    "patchelf"
+  ];
+
   build-system = [
     meson
     meson-python
     ninja
     python-sbom
+    python-sbom-backend
   ];
 
   pythonImportsCheck = [ "turbohtml" ];
