From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Adds preliminary gcc-ng infra.
Date: Thu, 17 May 2018 06:52:43 +0000
Message-ID: <40637.patch.7b1a29a11524@nixpkgs.nixlore.dev>
In-Reply-To: <40637@nixpkgs.nixlore.dev>
References: <40637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40637/commits/7b1a29a11524984de80665bb6df2b0da113e5c9f
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/7/default-ng-prebuilt.nix   | 70 +++++++++++++++++++
 .../compilers/gcc/7/default-ng.nix            | 44 ++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
 create mode 100644 pkgs/development/compilers/gcc/7/default-ng.nix

diff --git a/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix b/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
new file mode 100644
index 000000000000..ee7e278d3b2a
--- /dev/null
+++ b/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
@@ -0,0 +1,70 @@
+{ stdenv, targetPackages, fetchurl, targetPlatform, hostPlatform
+, langC ? true, langCC ? true, langFortran ? false
+, langObjC ? targetPlatform.isDarwin
+, langObjCpp ? targetPlatform.isDarwin
+, langJava ? false
+, langGo ? false
+# build deps
+, gmp, mpfr, libmpc
+, extraBuildInputs ? []
+, extraConfigureFlags ? []
+, ... }:
+
+with stdenv.lib;
+
+let version = "7.3.0";
+in stdenv.mkDerivation ({
+
+  name = "gcc-${version}-prebuilt" + optionalString (targetPlatform != hostPlatform) "-${targetPlatform.config}";
+
+  src = fetchurl {
+    url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
+    sha256 = "0p71bij6bfhzyrs8676a8jmpjsfz392s2rg862sdnsk30jpacb43";
+  };
+
+  buildInputs = [
+    gmp mpfr libmpc #libelf
+    stdenv.cc.bintools # For linking code at run-time
+  ] ++ extraBuildInputs;
+
+  configurePlatforms = [ "build" "host" ] ++ optional (targetPlatform != hostPlatform) "target";
+
+  configureFlags = [
+    "--enable-languages=${
+        concatStrings (intersperse ","
+          (  optional langC        "c"
+          ++ optional langCC       "c++"
+          ++ optional langFortran  "fortran"
+          ++ optional langJava     "java"
+          ++ optional langGo       "go"
+          ++ optional langObjC     "objc"
+          ++ optional langObjCpp   "obj-c++"
+          )
+        )
+      }"
+      "--disable-multilib"
+      "--with-bugurl=https://github.com/nixos/nixpkgs/issues"
+      "--with-gmp-include=${gmp.dev}/include"
+      "--with-gmp-lib=${gmp.out}/lib"
+      "--with-mpfr-include=${mpfr.dev}/include"
+      "--with-mpfr-lib=${mpfr.out}/lib"
+      "--with-mpc=${libmpc}"
+
+      "--with-threads=posix"
+
+      # we need to ensure that we set the proper assembler and linker. If we don't
+      # we can't change this at runtime anymore -- m(
+      "--with-as=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-as"
+      "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"
+    ] ++ extraConfigureFlags;
+
+  # don't fail with: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
+  hardeningDisable = [ "format" ];
+  enableParallelBuilding = true;
+
+  makeFlags = [ "all-gcc" ];
+  # installTargets = "install-${component}";
+  installPhase = "mkdir -p $out && tar -czf $out/prebuilt.tar.gz .";
+  fixpuPhase = "";
+  dontPatchShebangs = true;
+})
diff --git a/pkgs/development/compilers/gcc/7/default-ng.nix b/pkgs/development/compilers/gcc/7/default-ng.nix
new file mode 100644
index 000000000000..5298ba2ab803
--- /dev/null
+++ b/pkgs/development/compilers/gcc/7/default-ng.nix
@@ -0,0 +1,44 @@
+{ stdenv, targetPackages, gcc-prebuilt, component, hostPlatform, targetPlatform
+, gmp, mpfr, libmpc, gcc, extraBuildInputs ? [] }:
+
+with stdenv.lib;
+
+let version = "7.3.0";
+in stdenv.mkDerivation ({
+
+  name = "gcc-${version}-${component}" + optionalString (targetPlatform != hostPlatform) "-${targetPlatform.config}";
+
+  buildInputs = extraBuildInputs ++ [
+    gcc-prebuilt
+    gmp mpfr libmpc
+    targetPackages.stdenv.cc.bintools
+  ] ++ optional (component != "gcc") gcc;
+
+  src = "${gcc-prebuilt}/prebuilt.tar.gz";
+  # prebuilt doesn't have a root directory.
+  setSourceRoot = "sourceRoot=`pwd`";
+
+  postPatch = ''
+    echo "rewriting prefix from ${gcc-prebuilt} -> $out"
+    find . \( -name mkheaders\* -o -name Makefile \) -exec \
+      sed -i -e "s|${gcc-prebuilt}|$out|g" {} \;
+  '';
+
+  # don't fail with: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
+  hardeningDisable = [ "format" ];
+  enableParallelBuilding = true; # (component == "gcc"); #true;
+
+  # We've already done the treewide configure
+  # in the gcc-prebuilt.
+  configurePhase = ''
+    echo "configure disabled"
+  '';
+  dontStrip = true;
+
+#  outputs = [ "out" "lib" "man" "info" ];
+  makeFlags = [ "all-${component}" ];
+  installTargets = "install-${component}";
+#  postInstall = ''
+#    ls -lah $out/
+#  '';
+} // optionalAttrs (component == "gcc") { buildPhase = ""; })
