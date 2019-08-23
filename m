From: "Lucio Delelis" <ldelelis@est.frba.utn.edu.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pyfcm: build from github, rather than Pypi
Date: Fri, 23 Aug 2019 03:07:04 +0000
Message-ID: <67321.patch.4219f8c4d9db@nixpkgs.nixlore.dev>
In-Reply-To: <67321@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321/commits/4219f8c4d9db808c11046f5bc4550fe4924dbe89
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyfcm/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyfcm/default.nix b/pkgs/development/python-modules/pyfcm/default.nix
index 449b545bea46..a12d28a1183d 100644
--- a/pkgs/development/python-modules/pyfcm/default.nix
+++ b/pkgs/development/python-modules/pyfcm/default.nix
@@ -1,21 +1,23 @@
 { lib
-, fetchPypi
+, fetchFromGitHub
 , buildPythonPackage
-, requests-toolbelt
+, requests
 }:
 
 buildPythonPackage rec {
   pname = "pyfcm";
   version = "1.4.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "cce6c999d8ffe39a44c42329f40c73306586102c6379fc726ea217070b72b967";
+  src = fetchFromGitHub {
+    owner = "olucurious";
+    repo = "pyfcm";
+    rev = "${version}";
+    sha256 = "0aj10yvjsc04j15zbn403i83j7ra5yg35pi3ywkyakk8n1s0s3qg";
   };
 
-  propagatedBuildInputs = [ requests-toolbelt ];
+  propagatedBuildInputs = [ requests ];
 
-  # Pypi does not provide test files
+  # pyfcm's unit testing suite requires network access
   doCheck = false;
 
   meta = with lib; {
