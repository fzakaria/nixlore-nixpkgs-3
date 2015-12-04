From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halide: init at 2015.10.22
Date: Fri, 04 Dec 2015 04:04:13 +0000
Message-ID: <11447.patch.82cdfb72cdb3@nixpkgs.nixlore.dev>
In-Reply-To: <11447@nixpkgs.nixlore.dev>
References: <11447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11447/commits/82cdfb72cdb39b4568885f56277aecbd3304abfc
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/compilers/halide/default.nix

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
new file mode 100644
index 000000000000..bd45c96036b9
--- /dev/null
+++ b/pkgs/development/compilers/halide/default.nix
@@ -0,0 +1,48 @@
+{ lib, clangStdenv, fetchFromGitHub, llvm }:
+
+clangStdenv.mkDerivation {
+  name = "halide-2015.10.22";
+
+  src = fetchFromGitHub {
+    owner = "halide";
+    repo = "Halide";
+    rev = "release_2015_10_22";
+    sha256 = "1fmgz43va468194nxpg4yhmck8819h0ckk7dzydh8m8vj0hyqkva";
+  };
+
+  buildInputs = [ llvm ];
+
+  # It's not sufficent to pass CXX=clang++ in buildInputs
+  # because one line of the makefile has g++ hardcoded
+  patchPhase = ''
+    substituteInPlace Makefile --replace "g++" "c++"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/include $out/lib $out/share/halide/tutorial/images $out/share/halide/tools $out/share/halide/tutorial/figures
+    cp bin/libHalide.a bin/libHalide.so $out/lib
+    cp include/Halide.h $out/include
+    cp include/HalideRuntim*.h $out/include
+    cp tutorial/images/*.png $out/share/halide/tutorial/images
+    cp tutorial/figures/*.gif $out/share/halide/tutorial/figures
+    cp tutorial/figures/*.jpg $out/share/halide/tutorial/figures
+    cp tutorial/figures/*.mp4 $out/share/halide/tutorial/figures
+    cp tutorial/*.cpp $out/share/halide/tutorial
+    cp tutorial/*.h $out/share/halide/tutorial
+    cp tutorial/*.sh $out/share/halide/tutorial
+    cp tools/mex_halide.m $out/share/halide/tools
+    cp tools/GenGen.cpp $out/share/halide/tools
+    cp tools/halide_image.h $out/share/halide/tools
+    cp tools/halide_image_io.h $out/share/halide/tools
+  '' + lib.optionalString clangStdenv.isDarwin ''
+    install_name_tool -id $out/lib/libHalide.so $out/lib/libHalide.so
+  '';
+
+  meta = {
+    description = "A language for image processing and computational photography";
+    homepage = http://halide-lang.org;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.spwhitt ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf2f907ebca..960e5173f757 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4074,6 +4074,8 @@ let
   };
   inherit (haskellPackages) ghc cabal-install stack;
 
+  halide = callPackage ../development/compilers/halide { };
+
   haxe = callPackage ../development/compilers/haxe {
     inherit (ocamlPackages) camlp4;
   };
