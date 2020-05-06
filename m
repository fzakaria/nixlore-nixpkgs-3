From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] pythonPackages.{colorthief,colorz,haishoku}: add imports check
Date: Wed, 06 May 2020 04:52:54 +0000
Message-ID: <87054.patch.5fadc7daa5fc@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/5fadc7daa5fc74921445cbec0c0ed42f118d5cc2
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorthief/default.nix | 4 ++++
 pkgs/development/python-modules/colorz/default.nix     | 4 ++++
 pkgs/development/python-modules/haishoku/default.nix   | 5 +++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/colorthief/default.nix b/pkgs/development/python-modules/colorthief/default.nix
index f17b2a792f6b..b4d987f0e6cf 100644
--- a/pkgs/development/python-modules/colorthief/default.nix
+++ b/pkgs/development/python-modules/colorthief/default.nix
@@ -11,6 +11,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pillow ];
 
+  # No tests
+  doCheck = false;
+  pythonImportsCheck = [ "colorthief" ];
+
   meta = with lib; {
     description = "Module for grabbing the color palette from an image";
     homepage = "https://github.com/fengsp/color-thief-py";
diff --git a/pkgs/development/python-modules/colorz/default.nix b/pkgs/development/python-modules/colorz/default.nix
index 67698087b67e..2584d7d76d33 100644
--- a/pkgs/development/python-modules/colorz/default.nix
+++ b/pkgs/development/python-modules/colorz/default.nix
@@ -11,6 +11,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pillow scipy ];
 
+  # No tests
+  doCheck = false;
+  pythonImportsCheck = [ "colorz" ];
+
   meta = with lib; {
     description = "Python color scheme generator";
     homepage = "https://github.com/metakirby5/colorz";
diff --git a/pkgs/development/python-modules/haishoku/default.nix b/pkgs/development/python-modules/haishoku/default.nix
index 2c317d9d36a4..1fe848e8e579 100644
--- a/pkgs/development/python-modules/haishoku/default.nix
+++ b/pkgs/development/python-modules/haishoku/default.nix
@@ -11,6 +11,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pillow ];
 
+  # WARNING: Testing via this command is deprecated and will be removed in a future version. Users
+  # looking for a generic test entry point independent of test runner are encouraged to use tox
+  doCheck = false;
+  pythonImportsCheck = [ "haishoku" ];
+
   meta = with lib; {
     description = "Tool for grabbing dominant color palette from images";
     homepage = "https://github.com/LanceGin/haishoku";
