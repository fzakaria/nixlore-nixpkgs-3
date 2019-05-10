From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pythonPackages.imgaug: 0.3.0 -> 0.4.0
Date: Fri, 10 May 2019 21:21:54 +0000
Message-ID: <61253.patch.0a108d09d5b3@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/0a108d09d5b3ca5645934490664fc7d1e0af726f
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/imgaug/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
index 82f10c1bb74c..3c275ad9ae98 100644
--- a/pkgs/development/python-modules/imgaug/default.nix
+++ b/pkgs/development/python-modules/imgaug/default.nix
@@ -4,7 +4,7 @@
 , imagecorruptions
 , numpy
 , opencv3
-, pytest
+, pytestCheckHook
 , scikitimage
 , scipy
 , shapely
@@ -43,11 +43,16 @@ buildPythonPackage rec {
     six
   ];
 
-  checkPhase = ''
-     pytest ./test
-  '';
+  # checkPhase = ''
+  #    pytest
+  # '';
+
+  pytestFlagsArray = [ 
+    # imagecorruptions not currently in nixpkgs
+    "--ignore=test/augmenters/test_imgcorruptlike.py"
+  ];
 
-  checkInputs = [ opencv3 pytest ];
+  checkInputs = [ pytestCheckHook ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/aleju/imgaug";
