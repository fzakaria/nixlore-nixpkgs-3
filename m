From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.tld: enable tests
Date: Wed, 01 May 2019 13:38:46 +0000
Message-ID: <60640.patch.7a22dc48156a@nixpkgs.nixlore.dev>
In-Reply-To: <60640@nixpkgs.nixlore.dev>
References: <60640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60640/commits/7a22dc48156a8db600240cdfd617f1ca1667a1b6
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tld/default.nix            | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tld/default.nix b/pkgs/development/python-modules/tld/default.nix
index 85991af4ba13..3a21ce57fe7a 100644
--- a/pkgs/development/python-modules/tld/default.nix
+++ b/pkgs/development/python-modules/tld/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchPypi, buildPythonPackage, six }:
+{ stdenv, fetchPypi, python }:
 
-buildPythonPackage rec {
+python.pkgs.buildPythonPackage rec {
   pname   = "tld";
   version = "0.9.3";
 
@@ -9,8 +9,20 @@ buildPythonPackage rec {
     sha256 = "0i0prgwrmm157h6fa5bx9wm0m70qq2nhzp743374a94p9s766rpp";
   };
 
-  doCheck = false;
-  propagatedBuildInputs = [ six ];
+  propagatedBuildInputs = with python.pkgs; [ six ];
+  checkInputs = with python.pkgs; [ factory_boy faker pytest pytestcov tox ];
+
+  # https://github.com/barseghyanartur/tld/issues/54
+  disabledTests = stdenv.lib.concatMapStringsSep " and " (s: "not " + s) ([
+    "test_1_update_tld_names"
+    "test_1_update_tld_names_command"
+    "test_2_update_tld_names_module"
+  ]);
+
+  checkPhase = ''
+      export PATH="$PATH:$out/bin"
+      py.test -k '${disabledTests}'
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://github.com/barseghyanartur/tld;
