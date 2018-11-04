From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible: switch to python3
Date: Sun, 04 Nov 2018 22:05:03 +0000
Message-ID: <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
In-Reply-To: <49764@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764/commits/a8023758b7960a464122773bb37c1d9473721d37
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-ansible/default.nix | 7 +++----
 pkgs/development/tools/ansible-lint/default.nix           | 8 ++++----
 pkgs/tools/admin/ansible/default.nix                      | 4 ++--
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index 09d8aa40e197..6604aa8cf041 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -4,13 +4,12 @@
 , ansible
 , pytest
 , mock
-, isPy3k
+, python3Packages
 }:
 
-buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   version = "2.0.1";
   pname = "pytest-ansible";
-  disabled = isPy3k;
 
   src = fetchPypi {
     inherit pname version;
@@ -24,7 +23,7 @@ buildPythonPackage rec {
   # requires pandoc < 2.0
   # buildInputs = [ setuptools-markdown ];
   checkInputs =  [ mock ];
-  propagatedBuildInputs = [ ansible pytest ];
+  propagatedBuildInputs = [ python3Packages.pytest ansible ];
 
   # tests not included with release
   doCheck = false;
diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
index 5433725b3050..bd9beac30187 100644
--- a/pkgs/development/tools/ansible-lint/default.nix
+++ b/pkgs/development/tools/ansible-lint/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, pythonPackages, ansible }:
+{ stdenv, fetchFromGitHub, python3Packages, ansible }:
 
-pythonPackages.buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "ansible-lint";
   version = "3.4.23";
 
@@ -11,9 +11,9 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "0cnfgxh5m7alzm811hc95jigbca5vc1pf8fjazmsakmhdjyfbpb7";
   };
 
-  propagatedBuildInputs = with pythonPackages; [ pyyaml six ] ++ [ ansible ];
+  propagatedBuildInputs = with python3Packages; [ pyyaml six ] ++ [ ansible ];
 
-  checkInputs = [ pythonPackages.nose ];
+  checkInputs = [ python3Packages.nose ];
 
   postPatch = ''
     patchShebangs bin/ansible-lint
diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index d1ae8cb503be..8cf3a3aca3f3 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchurl, python2
+{ stdenv, fetchurl, python3
 , windowsSupport ? false
 }:
 
 let
-  generic = { version, sha256, py ? python2 }: py.pkgs.buildPythonPackage rec {
+  generic = { version, sha256, py ? python3 }: py.pkgs.buildPythonPackage rec {
     pname = "ansible";
     inherit version;
 
