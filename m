From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] use pythonPackages instead of python27.pkgs
Date: Thu, 23 Apr 2020 00:09:07 +0000
Message-ID: <85827.patch.b0d38949a056@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/b0d38949a056a7429adc05f69d7913a59ba45d51
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/deps.nix     | 17 +++++++++--------
 pkgs/development/misc/resholve/resholve.nix |  7 ++++---
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index 2aefc0bf7fa5..c0e3e7c5529e 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -1,4 +1,5 @@
 { stdenv
+, pythonPackages
 , fetchFromGitHub
 , makeWrapper
 , # re2c deps
@@ -8,7 +9,6 @@
 , # oil deps
   readline
 , cmark
-, python27
 , file
 , glibcLocales
 , oilPatches ? [ ]
@@ -43,9 +43,9 @@ rec {
     '';
   };
 
-  py-yajl = python27.pkgs.buildPythonPackage rec {
-    pname = "oil-pyyajl";
-    version = "unreleased";
+  py-yajl = pythonPackages.buildPythonPackage rec {
+    pname = "oil-pyyajl-unstable";
+    version = "2019-12-05";
     src = fetchFromGitHub {
       owner = "oilshell";
       repo = "py-yajl";
@@ -58,9 +58,10 @@ rec {
   };
 
   # resholve's primary dependency is this developer build of the oil shell.
-  oildev = python27.pkgs.buildPythonPackage rec {
-    pname = "oil";
-    version = "undefined";
+  oildev = pythonPackages.buildPythonPackage rec {
+    pname = "oildev-unstable";
+    version = "2020-03-31";
+    disabled = !pythonPackages.isPy27;
 
     src = fetchFromGitHub {
       owner = "oilshell";
@@ -119,7 +120,7 @@ rec {
     nativeBuildInputs = [ re2c file ];
 
     # runtime deps
-    propagatedBuildInputs = with python27.pkgs; [ python27 six typing ];
+    propagatedBuildInputs = with pythonPackages; [ six typing ];
 
     doCheck = true;
     dontStrip = true;
diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index fe379b09cbd4..d336b38057b8 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -1,11 +1,11 @@
 { stdenv
 , callPackage
+, pythonPackages
 , installShellFiles
 , fetchFromGitHub
 , file
 , findutils
 , gettext
-, python27
 , bats
 , bash
 , doCheck ? true
@@ -33,15 +33,16 @@ let
   };
   resolveTimeDeps = [ file findutils gettext ];
 in
-python27.pkgs.buildPythonApplication {
+pythonPackages.buildPythonApplication {
   pname = "resholve";
   inherit version;
   src = rSrc;
   format = "other";
+  disabled = !pythonPackages.isPy27;
 
   nativeBuildInputs = [ installShellFiles ];
 
-  propagatedBuildInputs = [ deps.oildev python27.pkgs.ConfigArgParse ];
+  propagatedBuildInputs = [ deps.oildev pythonPackages.ConfigArgParse ];
 
   patchPhase = ''
     for file in resholve; do
