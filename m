From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pyqrcode: Fix license and use fetchPypi.
Date: Fri, 03 Mar 2017 14:19:21 +0000
Message-ID: <23445.patch.6329b421693c@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445/commits/6329b421693cfe07df03a9d311c4748d3292ccf1
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1d083babf5f..f1c299afb26a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18363,17 +18363,19 @@ in {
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
 
