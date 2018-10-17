From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] pythonPackages.editorconfig: refactor join with EditorConfig attr
Date: Wed, 17 Oct 2018 16:00:59 +0000
Message-ID: <48633.patch.de2220816a88@nixpkgs.nixlore.dev>
In-Reply-To: <48633@nixpkgs.nixlore.dev>
References: <48633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48633/commits/de2220816a88fda3b0efd8f2cc94b430e637347b
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/editorconfig/default.nix      |  2 +-
 pkgs/top-level/python-packages.nix               | 16 +---------------
 2 files changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/editorconfig/default.nix b/pkgs/development/python-modules/editorconfig/default.nix
index 82338bbcc8fa..97e486a0532b 100644
--- a/pkgs/development/python-modules/editorconfig/default.nix
+++ b/pkgs/development/python-modules/editorconfig/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "EditorConfig";
-  version = "0.12.0";
+  version = "0.12.1";
 
   # fetchgit used to ensure test submodule is available
   src = fetchgit {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e5dd5d4de75..6bde2d0a1fb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2803,21 +2803,7 @@ in {
 
   h2 = callPackage ../development/python-modules/h2 { };
 
-  editorconfig = buildPythonPackage rec {
-    name = "EditorConfig-${version}";
-    version = "0.12.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/e/editorconfig/${name}.tar.gz";
-      sha256 = "1qxqy9wfrpb2ldrk5nzidkpymc55lpf9lg3m8c8a5531jmbwhlwb";
-    };
-
-    meta = {
-      description = "EditorConfig File Locator and Interpreter for Python";
-      homepage = https://editorconfig.org/;
-      license = licenses.psfl;
-    };
-  };
+  editorconfig = callPackage ../development/python-modules/editorconfig { };
 
   mock = buildPythonPackage (rec {
     name = "mock-2.0.0";
