From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: explicitly use python2Packages
Date: Fri, 03 Aug 2018 16:32:03 +0000
Message-ID: <44413.patch.3a73a68dcfb5@nixpkgs.nixlore.dev>
In-Reply-To: <44413@nixpkgs.nixlore.dev>
References: <44413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44413/commits/3a73a68dcfb57069cc90df564578cbda815b59b5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The README tells us to use `pip2`. I infer that this package is not python3-compatible.
Also, the build fails when using `python3Packages`.
---
 pkgs/development/tools/ansible-lint/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
index 16d2782b7340..306dd1924621 100644
--- a/pkgs/development/tools/ansible-lint/default.nix
+++ b/pkgs/development/tools/ansible-lint/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, pythonPackages, ansible }:
+{ stdenv, fetchFromGitHub, python2Packages, ansible }:
 
-pythonPackages.buildPythonPackage rec {
+python2Packages.buildPythonPackage rec {
   pname = "ansible-lint";
   version = "3.4.20";
 
@@ -11,9 +11,9 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "0wgczijrg5azn2f63hjbkas1w0f5hbvxnk3ia53w69mybk0gy044";
   };
 
-  propagatedBuildInputs = with pythonPackages; [ pyyaml six ] ++ [ ansible ];
+  propagatedBuildInputs = with python2Packages; [ pyyaml six ] ++ [ ansible ];
 
-  checkInputs = [ pythonPackages.nose ];
+  checkInputs = [ python2Packages.nose ];
 
   postPatch = ''
     patchShebangs bin/ansible-lint
