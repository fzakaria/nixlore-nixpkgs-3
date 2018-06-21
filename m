From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm_6: add patch to fix missing header
Date: Thu, 21 Jun 2018 16:11:29 +0000
Message-ID: <42332.patch.4d8c691a37f9@nixpkgs.nixlore.dev>
In-Reply-To: <42332@nixpkgs.nixlore.dev>
References: <42332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42332/commits/4d8c691a37f90a2553589f3c769afe53a6f8ab01
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/6/llvm.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index 9cae65ef1030..b7f274c37612 100644
--- a/pkgs/development/compilers/llvm/6/llvm.nix
+++ b/pkgs/development/compilers/llvm/6/llvm.nix
@@ -43,6 +43,14 @@ in stdenv.mkDerivation (rec {
 
   propagatedBuildInputs = [ ncurses zlib ];
 
+  patches = [
+    # Fix missing header
+    (fetchpatch {
+      url = https://github.com/llvm-mirror/llvm/commit/7c9054610e354340f9474dcd13a927f929912d1d.patch;
+      sha256 = "1qg4w8j8cwjavi5i4nb7gn6nbhg36ar3q6avyr2za6awb127zrai";
+    })
+  ];
+
   postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
     substituteInPlace cmake/modules/AddLLVM.cmake \
       --replace 'set(_install_name_dir INSTALL_NAME_DIR "@rpath")' "set(_install_name_dir INSTALL_NAME_DIR "$lib/lib")" \
