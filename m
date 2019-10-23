From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipenv: only use runtime deps in PYTHONPATH
Date: Wed, 23 Oct 2019 07:10:08 +0000
Message-ID: <71778.patch.8014aa293ce0@nixpkgs.nixlore.dev>
In-Reply-To: <71778@nixpkgs.nixlore.dev>
References: <71778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71778/commits/8014aa293ce0aa4295c9ad5de3efd61e80e9fbda
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 33 ++++++++++-------------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index b6c8c1decfec..63123aaabc30 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -1,17 +1,18 @@
 { lib
-, buildPythonApplication
-, certifi
-, setuptools
-, invoke
-, parver
-, pip
-, requests
-, virtualenv
-, fetchPypi
-, virtualenv-clone
+, python3
 }:
 
-buildPythonApplication rec {
+with python3.pkgs;
+
+let
+  runtimeDeps = [
+    certifi
+    setuptools
+    pip
+    virtualenv
+    virtualenv-clone
+  ];
+in buildPythonApplication rec {
   pname = "pipenv";
   version = "2018.11.26";
 
@@ -24,17 +25,11 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ invoke parver ];
 
-  propagatedBuildInputs = [
-    certifi
-    setuptools
-    pip
-    virtualenv
-    virtualenv-clone
-  ];
+  propagatedBuildInputs = runtimeDeps;
 
   doCheck = false;
   makeWrapperArgs = [
-    "--set PYTHONPATH \".:$PYTHONPATH\""
+    "--set PYTHONPATH ${makePythonPath runtimeDeps}"
     "--set PIP_IGNORE_INSTALLED 1"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fadaeb7c8f3..c0ad293e7ef1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8999,7 +8999,7 @@ in
 
   pew = callPackage ../development/tools/pew {};
   poetry = with python3Packages; toPythonApplication poetry;
-  pipenv = python3Packages.callPackage ../development/tools/pipenv {};
+  pipenv = callPackage ../development/tools/pipenv {};
 
   pipewire = callPackage ../development/libraries/pipewire {};
 
