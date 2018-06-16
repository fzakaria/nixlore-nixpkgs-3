From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsenv, vs90wrapper: delete
Date: Sat, 16 Jun 2018 02:26:40 +0000
Message-ID: <42088.patch.cbae3d171ba8@nixpkgs.nixlore.dev>
In-Reply-To: <42088@nixpkgs.nixlore.dev>
References: <42088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42088/commits/cbae3d171ba81af4c383f0f6f7f068c1cb11911c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vsenv/build-solution.nix    | 18 ------------------
 pkgs/build-support/vsenv/default.nix           |  7 -------
 .../compilers/vs90wrapper/default.nix          |  9 ---------
 pkgs/top-level/all-packages.nix                |  6 ------
 4 files changed, 40 deletions(-)
 delete mode 100644 pkgs/build-support/vsenv/build-solution.nix
 delete mode 100644 pkgs/build-support/vsenv/default.nix
 delete mode 100644 pkgs/development/compilers/vs90wrapper/default.nix

diff --git a/pkgs/build-support/vsenv/build-solution.nix b/pkgs/build-support/vsenv/build-solution.nix
deleted file mode 100644
index 32dd06abfaf3..000000000000
--- a/pkgs/build-support/vsenv/build-solution.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{stdenv, vs}:
-{ name
-, src
-, slnFile
-, baseDir ? "."
-, extraBuildInputs ? []
-}:
-
-stdenv.mkDerivation {
-  inherit name src;
-  installPhase = ''
-    cd ${baseDir}
-    vcbuild.exe /rebuild ${slnFile}
-    mkdir -p $out
-    cp Debug/* $out
-  '';
-  buildInputs = [ vs ] ++ extraBuildInputs;
-}
diff --git a/pkgs/build-support/vsenv/default.nix b/pkgs/build-support/vsenv/default.nix
deleted file mode 100644
index 689762535197..000000000000
--- a/pkgs/build-support/vsenv/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{stdenv, vs}:
-
-{
-  buildSolution = import ./build-solution.nix {
-    inherit stdenv vs;
-  };  
-}
diff --git a/pkgs/development/compilers/vs90wrapper/default.nix b/pkgs/development/compilers/vs90wrapper/default.nix
deleted file mode 100644
index 341833fdf472..000000000000
--- a/pkgs/development/compilers/vs90wrapper/default.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{stdenv}:
-
-stdenv.mkDerivation {
-  name = "visual-studio-9.0";
-  buildCommand = ''
-    mkdir -p $out/bin
-    ln -s "/cygdrive/c/Program Files/Microsoft Visual Studio 9.0/VC/vcpackages/vcbuild.exe" $out/bin/vcbuild.exe
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a15909b01e7..0c9de1d9bec3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -150,10 +150,6 @@ with pkgs;
 
   ebook2cw = callPackage ../applications/misc/ebook2cw { };
 
-  vsenv = callPackage ../build-support/vsenv {
-    vs = vs90wrapper;
-  };
-
   fetchbower = callPackage ../build-support/fetchbower {
     inherit (nodePackages) bower2nix;
   };
@@ -7070,8 +7066,6 @@ with pkgs;
 
   valadoc = callPackage ../development/tools/valadoc { };
 
-  vs90wrapper = callPackage ../development/compilers/vs90wrapper { };
-
   wla-dx = callPackage ../development/compilers/wla-dx { };
 
   wrapCCWith =
