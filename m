From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.osxphotos: 0.76.1 -> 0.78.3
Date: Sat, 19 Dec 2026 00:21:51 +0000
Message-ID: <604459.patch.8506cedde75f@nixpkgs.nixlore.dev>
In-Reply-To: <604459@nixpkgs.nixlore.dev>
References: <604459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604459/commits/8506cedde75f0c6adb8f5c90d2fec6ed4cdd8c6e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osxphotos/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 6f700a44e9f4..ec2a13412c4a 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-
+  fetchpatch2,
   beautifulsoup4,
   bitmath,
   bpylist2,
@@ -35,6 +35,7 @@
   wurlitzer,
   xdg-base-dirs,
   # tests
+  python,
   pytestCheckHook,
   pytest-mock,
   writableTmpDirAsHomeHook,
@@ -42,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "osxphotos";
-  version = "0.76.1";
+  version = "0.78.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "osxphotos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZpY9T4Y0ZQmBgbFM0S/AuVw9YOpuM6V6CUW5GUHTjXI=";
+    hash = "sha256-nqNM5Y1+PTFybs2aouLW8UnI9BWbbZU0kD2Whfel7ng=";
   };
 
   pythonRelaxDeps = [
@@ -99,6 +100,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "osxphotos" ];
 
+  env.TZDIR="${tzdata}/${python.sitePackages}/tzdata/zoneinfo";
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
