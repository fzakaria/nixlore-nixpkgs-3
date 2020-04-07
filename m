From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py3to2: fix metadata for repology
Date: Tue, 07 Apr 2020 21:19:15 +0000
Message-ID: <84669.patch.89f2d481d0de@nixpkgs.nixlore.dev>
In-Reply-To: <84669@nixpkgs.nixlore.dev>
References: <84669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84669/commits/89f2d481d0de7aee7ed3d6d63f05e58fa7c2c503
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/3to2/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
index 123cf3f4741a..1f11649c533f 100644
--- a/pkgs/development/python-modules/3to2/default.nix
+++ b/pkgs/development/python-modules/3to2/default.nix
@@ -5,12 +5,11 @@
 }:
 
 buildPythonPackage rec {
-  pname = "py3to2";
+  pname = "3to2";
   version = "1.1.1";
 
   src = fetchPypi {
-    inherit version;
-    pname = "3to2";
+    inherit version pname;
     extension = "zip";
     sha256 = "fef50b2b881ef743f269946e1090b77567b71bb9a9ce64b7f8e699b562ff685c";
   };
@@ -25,7 +24,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    homepage = https://bitbucket.org/amentajo/lib3to2;
+    homepage = "https://bitbucket.org/amentajo/lib3to2";
     description = "Refactors valid 3.x syntax into valid 2.x syntax, if a syntactical conversion is possible";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mt-caret ];
