From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Wed, 20 Feb 2019 20:15:43 +0000
Message-ID: <55422.rc258658227@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257514030@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257514030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258658227
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCLI11_TESTING=OFF"

Hmm indeed this gtest thing is tricky. Here is how I got it right:
```diff
diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
index 87b409562b7..bd735373539 100644
--- a/pkgs/development/tools/misc/cli11/default.nix
+++ b/pkgs/development/tools/misc/cli11/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, gtest }:
+{ stdenv, fetchFromGitHub, cmake, python, gtest, boost }:
 
 stdenv.mkDerivation rec {
   name = "cli11-${version}";
@@ -15,23 +15,12 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  checkInputs = [
-    gtest
-  ];
-
-
-  # NOTE: disabling tests due to gtest not found issue
-  doCheck = false;
-  cmakeFlags = [
-    "-DCLI11_TESTING=OFF"
-  #  "-DNO_GTEST=ON"
-  #  "-DGTEST_ROOT=${gtest.src}/googletest"
-  #  "-DGTEST_INCLUDE_DIR=${gtest.dev}/include"
-  #  "-DGTEST_HOME=${gtest}"
-  #  "-DCMAKE_CURRENT_BINARY_DIR=${gtest.dev}/bin"
-  #  "-DBUILD_SHARED_LIBS=ON"
-  #  "-DGTEST_LIB_DIR=${gtest.dev}/lib"
-  ];
+  doCheck = true;
+  preConfigure = stdenv.lib.optionalString doCheck ''
+    rm -rf extern/googletest
+    ln -sf ${gtest.src} extern/googletest
+  '';
+  checkInputs = [ boost python ];
 
   enableParallelBuilding = true;
```
The symlink is necessary because of https://github.com/CLIUtils/CLI11/blob/master/tests/CMakeLists.txt#L1
