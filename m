From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-optimize: 0.6 -> 0.7.4
Date: Wed, 27 May 2020 12:04:45 +0000
Message-ID: <89013.patch.18d3975f3a0e@nixpkgs.nixlore.dev>
In-Reply-To: <89013@nixpkgs.nixlore.dev>
References: <89013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89013/commits/18d3975f3a0e1f66df703cd1876d3d39a4c689be
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-optimize/default.nix        | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
index f8e30397189b..2cbebcf7e655 100644
--- a/pkgs/development/python-modules/scikit-optimize/default.nix
+++ b/pkgs/development/python-modules/scikit-optimize/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, isPy27
+, matplotlib
 , numpy
 , scipy
 , scikitlearn
@@ -10,16 +12,18 @@
 
 buildPythonPackage rec {
   pname = "scikit-optimize";
-  version = "0.6";
+  version = "0.7.4";
+  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "scikit-optimize";
     repo = "scikit-optimize";
     rev = "v${version}";
-    sha256 = "1srbb20k8ddhpcfxwdflapfh6xfyrd3dnclcg3bsfq1byrcmv0d4";
+    sha256 = "1wjvcvlgan9gps70ghgj42y4v3lhp0r65rwpp1fs4impzqkaxsia";
   };
 
   propagatedBuildInputs = [
+    matplotlib
     numpy
     scipy
     scikitlearn
@@ -30,9 +34,8 @@ buildPythonPackage rec {
     pytest
   ];
 
-  # remove --ignore at next release > 0.6
   checkPhase = ''
-    pytest skopt --ignore skopt/tests/test_searchcv.py
+    pytest skopt
   '';
 
   meta = with lib; {
