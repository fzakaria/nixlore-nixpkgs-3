From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] pyqrcode: Fix license and use fetchPypi.
Date: Sat, 17 Feb 2018 20:26:17 +0000
Message-ID: <35083.patch.c5fbc062b260@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/c5fbc062b260b15b188be489e4f34e64adc79905
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9984789fe69f..28fdd3386495 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16273,17 +16273,19 @@ in {
     in if isPy3k then py3 else py2;
 
   pyqrcode = buildPythonPackage rec {
-    name = "PyQRCode-1.2.1";
+    name = "${pname}-${version}";
+    pname = "PyQRCode";
+    version = "1.2.1";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/P/PyQRCode/${name}.tar.gz";
+    src = fetchPypi {
+      inherit pname version;
       sha256 = "1m9ln8k9v7dfbh1i81225hx5mdsh8mpf9g7r4wpbfmiyfcs7dgzx";
     };
 
     meta = {
       description = "A QR code generator written purely in Python with SVG, EPS, PNG and terminal output";
       home = "https://pypi.python.org/pypi/PyQRCode/";
-      license = licenses.bsd;
+      license = "bsd";
     };
   };
 
