From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws_shell: use python3 and buildPythonApplication
Date: Fri, 03 Aug 2018 17:44:30 +0000
Message-ID: <44418.patch.3776cae6e983@nixpkgs.nixlore.dev>
In-Reply-To: <44418@nixpkgs.nixlore.dev>
References: <44418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44418/commits/3776cae6e9834b99e4865afb1162fb1cc94153aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awscli/default.nix |  2 +-
 pkgs/tools/admin/aws_shell/default.nix             | 10 ++--------
 pkgs/top-level/all-packages.nix                    |  2 +-
 3 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/awscli/default.nix b/pkgs/development/python-modules/awscli/default.nix
index d5545aaba7aa..f52b915e82fd 100644
--- a/pkgs/development/python-modules/awscli/default.nix
+++ b/pkgs/development/python-modules/awscli/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchPypi
+{ lib, buildPythonPackage, fetchPypi
 , botocore, colorama, docutils, rsa, s3transfer, pyyaml
 , groff, less
 }:
diff --git a/pkgs/tools/admin/aws_shell/default.nix b/pkgs/tools/admin/aws_shell/default.nix
index c319c47ea7e4..0d5ee465ed41 100644
--- a/pkgs/tools/admin/aws_shell/default.nix
+++ b/pkgs/tools/admin/aws_shell/default.nix
@@ -1,14 +1,8 @@
 { stdenv
-, buildPythonPackage
-, fetchPypi
-, awscli
-, prompt_toolkit
-, boto3
-, configobj
-, pygments
+, python3
 }:
 
-buildPythonPackage rec {
+with python3.pkgs; buildPythonApplication rec {
   pname = "aws-shell";
   version = "0.2.0";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index caadcc73cd4d..3131c7798759 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -575,7 +575,7 @@ with pkgs;
 
   aws-rotate-key = callPackage ../tools/admin/aws-rotate-key { };
 
-  aws_shell = pythonPackages.callPackage ../tools/admin/aws_shell { };
+  aws_shell = callPackage ../tools/admin/aws_shell { };
 
   aws-sam-cli = callPackage ../development/tools/aws-sam-cli { };
 
