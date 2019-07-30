From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.datatable: fix darwin build
Date: Tue, 30 Jul 2019 20:34:26 +0000
Message-ID: <65613.patch.a18535140b3c@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613/commits/a18535140b3c7eb188c5542edc2b69925f48fb58
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datatable/default.nix | 6 ++++--
 pkgs/top-level/python-packages.nix                    | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 3ea926ac23be..52d101f00236 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -1,8 +1,10 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
 , llvm
+, openmp
 , typesentry
 , blessed
 , pytest
@@ -20,7 +22,7 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.5";
 
   propagatedBuildInputs = [ typesentry blessed ];
-  buildInputs = [ llvm ];
+  buildInputs = [ llvm ] ++ lib.optionals stdenv.isDarwin [ openmp ];
   checkInputs = [ pytest ];
 
   LLVM = llvm;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3e774b91e36..79e48c5e10e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -482,7 +482,9 @@ in {
 
   btchip = callPackage ../development/python-modules/btchip { };
 
-  datatable = callPackage ../development/python-modules/datatable { };
+  datatable = callPackage ../development/python-modules/datatable {
+    openmp = pkgs.llvmPackages.openmp;
+  };
 
   datamodeldict = callPackage ../development/python-modules/datamodeldict { };
 
