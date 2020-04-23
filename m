From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] use python27Packages instead of pythonPackages
Date: Thu, 23 Apr 2020 00:09:10 +0000
Message-ID: <85827.patch.5bbea0113176@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/5bbea01131762f9a67b2b8a3d160a80322d034ae
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/deps.nix     | 10 +++++-----
 pkgs/development/misc/resholve/resholve.nix |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index 51757c0e0d99..a4817f57a0cd 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -1,5 +1,5 @@
 { stdenv
-, pythonPackages
+, python27Packages
 , fetchFromGitHub
 , makeWrapper
 , # re2c deps
@@ -43,7 +43,7 @@ rec {
     '';
   };
 
-  py-yajl = pythonPackages.buildPythonPackage rec {
+  py-yajl = python27Packages.buildPythonPackage rec {
     pname = "oil-pyyajl-unstable";
     version = "2019-12-05";
     src = fetchFromGitHub {
@@ -58,10 +58,10 @@ rec {
   };
 
   # resholve's primary dependency is this developer build of the oil shell.
-  oildev = pythonPackages.buildPythonPackage rec {
+  oildev = python27Packages.buildPythonPackage rec {
     pname = "oildev-unstable";
     version = "2020-03-31";
-    disabled = !pythonPackages.isPy27;
+    disabled = !python27Packages.isPy27;
 
     src = fetchFromGitHub {
       owner = "oilshell";
@@ -94,7 +94,7 @@ rec {
 
     nativeBuildInputs = [ re2c file ];
 
-    propagatedBuildInputs = with pythonPackages; [ six typing ];
+    propagatedBuildInputs = with python27Packages; [ six typing ];
 
     doCheck = true;
     dontStrip = true;
diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index cffe4e83f24e..19108af72495 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -1,6 +1,6 @@
 { stdenv
 , callPackage
-, pythonPackages
+, python27Packages
 , installShellFiles
 , fetchFromGitHub
 , file
@@ -33,16 +33,16 @@ let
   };
   resolveTimeDeps = [ file findutils gettext ];
 in
-pythonPackages.buildPythonApplication {
+python27Packages.buildPythonApplication {
   pname = "resholve";
   inherit version;
   src = rSrc;
   format = "other";
-  disabled = !pythonPackages.isPy27;
+  disabled = !python27Packages.isPy27;
 
   nativeBuildInputs = [ installShellFiles ];
 
-  propagatedBuildInputs = [ deps.oildev pythonPackages.ConfigArgParse ];
+  propagatedBuildInputs = [ deps.oildev python27Packages.ConfigArgParse ];
 
   patchPhase = ''
     for file in resholve; do
