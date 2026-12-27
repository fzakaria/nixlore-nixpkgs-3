From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.html5-parser: modernize
Date: Sun, 27 Dec 2026 04:46:06 +0000
Message-ID: <607914.patch.2a675a74f83f@nixpkgs.nixlore.dev>
In-Reply-To: <607914@nixpkgs.nixlore.dev>
References: <607914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607914/commits/2a675a74f83f11ea6d57293380d360a6835b7474
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/html5-parser/default.nix         | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/html5-parser/default.nix b/pkgs/development/python-modules/html5-parser/default.nix
index e96ddf80deb1..a2ffa2df5843 100644
--- a/pkgs/development/python-modules/html5-parser/default.nix
+++ b/pkgs/development/python-modules/html5-parser/default.nix
@@ -8,25 +8,28 @@
   pkg-config,
   pkgs,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "html5-parser";
   version = "0.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "html5-parser";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-x3IuzQiIJL7dh/YBlmlm4taWnnaBkjC++NoUEvSmK9w=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ pkgs.libxml2 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     chardet
     lxml
   ];
@@ -46,4 +49,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
