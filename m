From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.osxphotos: 0.76.1 -> 0.78.3
Date: Sat, 19 Dec 2026 00:21:51 +0000
Message-ID: <604459.patch.de5c205dc2a1@nixpkgs.nixlore.dev>
In-Reply-To: <604459@nixpkgs.nixlore.dev>
References: <604459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604459/commits/de5c205dc2a11b81d32c27bc43b0b7f794ec6e2b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219002151.B5da8a5nUTxBNqE1RvciSMC-UB5kdsulrBtKU9j0XNA@z>

---
 .../development/python-modules/osxphotos/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 6f700a44e9f4..ec87c02b4d62 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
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
 
+  env.TZDIR = "${tzdata}/${python.sitePackages}/tzdata/zoneinfo";
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
@@ -106,11 +109,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    "test_datetime_naive_to_local"
-    "test_from_to_date_tz"
+    # require network access
     "test_function_url"
-    "test_get_local_tz"
-    "test_query_from_to_date_alt_location"
     "test_query_function_url"
   ];
 
