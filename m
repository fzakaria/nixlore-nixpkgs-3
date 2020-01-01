From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.openpyxl: 3.0.2 -> 3.0.1 [1] and enable tests use bitbucket src
Date: Wed, 01 Jan 2020 19:22:06 +0000
Message-ID: <76795.patch.362bb16b407d@nixpkgs.nixlore.dev>
In-Reply-To: <76795@nixpkgs.nixlore.dev>
References: <76795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76795/commits/362bb16b407d3743029762c30fb7db8fe1a1ef65
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1] https://bitbucket.org/openpyxl/openpyxl/issues/1373/broken-writer-with-lxml-defusedxml
---
 .../python-modules/openpyxl/default.nix       | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index a3f74f000939..d9ded1e54b4c 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -1,38 +1,43 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromBitbucket
 , isPy27
 , pytest
 , jdcal
 , et_xmlfile
 , lxml
+, pillow
 }:
 
 buildPythonPackage rec {
   pname = "openpyxl";
-  version = "3.0.2";
+  version = "3.0.1";
   disabled = isPy27; # 2.6.4 was final python2 release
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "eb68c08a72ac6d9812df181e88ebece3a68436364353eb6eda3bed863e3d73a6";
+  src = fetchFromBitbucket {
+    owner = "openpyxl";
+    repo = pname;
+    rev = version;
+    sha256 = "1svmnzby6sfdv1qkb1va8z8krysrcdzfjibnyzvl8jgpydcvi8v5";
   };
 
-  checkInputs = [ pytest ];
-  propagatedBuildInputs = [ jdcal et_xmlfile lxml ];
+  checkInputs = [
+    pytest
+    pillow
+  ];
 
-  postPatch = ''
-    # LICENSE.rst is missing, and setup.cfg currently doesn't contain anything useful anyway
-    # This should likely be removed in the next update
-    rm setup.cfg
-  '';
+  propagatedBuildInputs = [
+    jdcal
+    et_xmlfile
+    lxml
+  ];
 
-  # Tests are not included in archive.
-  # https://bitbucket.org/openpyxl/openpyxl/issues/610
-  doCheck = false;
+  checkPhase = ''
+    pytest openpyxl
+  '';
 
   meta = {
-    description = "A Python library to read/write Excel 2007 xlsx/xlsm files";
+    description = "A Python library to read/write Excel 2010 xlsx/xlsm/xltx/xltm files";
     homepage = https://openpyxl.readthedocs.org;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lihop sjourdois ];
