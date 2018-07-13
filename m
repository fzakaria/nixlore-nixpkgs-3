From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix python3 test cases using glibcLocales
Date: Fri, 13 Jul 2018 02:58:49 +0000
Message-ID: <43458.patch.86d74a89864d@nixpkgs.nixlore.dev>
In-Reply-To: <43458@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458/commits/86d74a89864dce1d6b4625c6c1ecd055228da05d
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aws-adfs/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
index 308c3f128e91..c42ad6f1d6c9 100644
--- a/pkgs/development/python-modules/aws-adfs/default.nix
+++ b/pkgs/development/python-modules/aws-adfs/default.nix
@@ -1,5 +1,5 @@
-{ lib, buildPythonPackage, fetchPypi, pythonPackages, isPy3k
-, pytest, pytestrunner, pytestcov, mock, lxml, boto3, requests, click, configparser }:
+{ lib, buildPythonPackage, fetchPypi
+, pytest, pytestrunner, pytestcov, mock, glibcLocales, lxml, boto3, requests, click, configparser }:
 
 buildPythonPackage rec {
   version = "0.12.0";
@@ -18,11 +18,11 @@ buildPythonPackage rec {
   # Test suite writes files to $HOME/.aws/, or /homeless-shelter if unset
   HOME = ".";
 
-  checkInputs = [ pytest pytestrunner pytestcov mock ];
-  propagatedBuildInputs = [ lxml boto3 requests click configparser ];
+  # Required for python3 tests, along with glibcLocales
+  LC_ALL = "en_US.UTF-8";
 
-  # Python3 tests fail with UTF-8 issues due to click
-  doCheck = !isPy3k;
+  checkInputs = [ glibcLocales pytest pytestrunner pytestcov mock ];
+  propagatedBuildInputs = [ lxml boto3 requests click configparser ];
 
   meta = {
     description = "Command line tool to ease aws cli authentication against ADFS";
