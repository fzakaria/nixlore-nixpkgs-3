From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] Add arm-frc-linux-gnueabi-gcc package
Date: Sun, 02 Apr 2017 22:23:07 +0000
Message-ID: <24578.patch.14141d9363ed@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/14141d9363ed23fc65159570ce54d8b0a92ff05d
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-gcc/default.nix     | 55 +++++++++++++++++++
 .../minorSOname.patch                         | 49 +++++++++++++++++
 .../no-nested-deprecated-warnings.patch       | 22 ++++++++
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
 create mode 100644 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch
 create mode 100644 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch

diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
new file mode 100644
index 000000000000..53c03921c4d8
--- /dev/null
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
@@ -0,0 +1,55 @@
+{stdenv, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  _target = "arm-frc-linux-gnueabi";
+
+  version = "4.9.4";
+  name = "${_target}-gcc-${version}";
+
+  src = fetchurl {
+    url = "ftp://gcc.gnu.org/pub/gcc/releases/gcc-${version}/gcc-${version}.tar.bz2";
+    sha256 = "0n2yx3gjlpr4kgqx845fj6amnmg25r2l6a7rzab5hxnpmar985hc";
+  };
+
+  buildInputs = [${_target}-binutils ${_target}-eglibc elfutils libmpc];
+
+  patches =
+  [
+    ./minorSOname.patch
+    ./no-nested-deprecated-warnings.patch
+  ]
+
+  configureFlags = "
+  --prefix=/usr
+  --program-prefix=${_target}-
+  --target=${_target}
+  --host=$CHOST
+  --build=$CHOST
+  --enable-shared
+  --disable-nls
+  --enable-threads=posix
+  --enable-languages=c,c++
+  --disable-multilib
+  --disable-multiarch
+  --with-sysroot=/usr/${_target}
+  --with-build-sysroot=/usr/${_target}
+  --with-as=/usr/bin/${_target}-as
+  --with-ld=/usr/bin/${_target}-ld
+  --with-cpu=cortex-a9
+  --with-float=softfp
+  --with-fpu=vfp
+  --with-specs='%{save-temps: -fverbose-asm} %{funwind-tables|fno-unwind-tables|mabi=*|ffreestanding|nostdlib:;:-funwind-tables}' //TODO: FIX THIS SHIT
+  --enable-lto
+  --with-pkgversion='GCC for FRC'
+  --with-cloog
+  --enable-poison-system-directories
+  --enable-plugin
+  --with-system-zlib
+  --disable-libmudflap
+  ";
+
+  buildFlags = "all-gcc all-target-libgcc all-target-libstdc++-v3";
+
+  installTargets = "install-gcc install-target-libgcc install-target-libstdc++-v3";
+}
diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch
new file mode 100644
index 000000000000..d97d12bc629a
--- /dev/null
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/minorSOname.patch
@@ -0,0 +1,49 @@
+Description: Make the default SONAME include minor numbers (c++)
+ This patch adds .0.20 to the end of the SONAME for libstdc++ to support
+ independent side-by-side usage of .17 and .20.
+ .
+ gcc-armel (4.9.1-0frc2) trusty; urgency=low
+ .
+   * Fixing dependency ambiguity yet again...
+Author: Patrick Plenefisch <phplenefisch@wpi.edu>
+
+---
+
+--- gcc-armel-4.9.1.orig/libstdc++-v3/configure
++++ gcc-armel-4.9.1/libstdc++-v3/configure
+@@ -10698,7 +10698,7 @@ gnu*)
+   need_lib_prefix=no
+   need_version=no
+   library_names_spec='${libname}${release}${shared_ext}$versuffix ${libname}${release}${shared_ext}${major} ${libname}${shared_ext}'
+-  soname_spec='${libname}${release}${shared_ext}$major'
++  soname_spec='${libname}${release}${shared_ext}$versuffix'
+   shlibpath_var=LD_LIBRARY_PATH
+   hardcode_into_libs=yes
+   ;;
+@@ -10824,7 +10824,7 @@ linux* | k*bsd*-gnu | kopensolaris*-gnu)
+   need_lib_prefix=no
+   need_version=no
+   library_names_spec='${libname}${release}${shared_ext}$versuffix ${libname}${release}${shared_ext}$major $libname${shared_ext}'
+-  soname_spec='${libname}${release}${shared_ext}$major'
++  soname_spec='${libname}${release}${shared_ext}$versuffix'
+   finish_cmds='PATH="\$PATH:/sbin" ldconfig -n $libdir'
+   shlibpath_var=LD_LIBRARY_PATH
+   shlibpath_overrides_runpath=no
+@@ -14382,7 +14382,7 @@ gnu*)
+   need_lib_prefix=no
+   need_version=no
+   library_names_spec='${libname}${release}${shared_ext}$versuffix ${libname}${release}${shared_ext}${major} ${libname}${shared_ext}'
+-  soname_spec='${libname}${release}${shared_ext}$major'
++  soname_spec='${libname}${release}${shared_ext}$versuffix'
+   shlibpath_var=LD_LIBRARY_PATH
+   hardcode_into_libs=yes
+   ;;
+@@ -14508,7 +14508,7 @@ linux* | k*bsd*-gnu | kopensolaris*-gnu)
+   need_lib_prefix=no
+   need_version=no
+   library_names_spec='${libname}${release}${shared_ext}$versuffix ${libname}${release}${shared_ext}$major $libname${shared_ext}'
+-  soname_spec='${libname}${release}${shared_ext}$major'
++  soname_spec='${libname}${release}${shared_ext}$versuffix'
+   finish_cmds='PATH="\$PATH:/sbin" ldconfig -n $libdir'
+   shlibpath_var=LD_LIBRARY_PATH
+   shlibpath_overrides_runpath=no
diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch
new file mode 100644
index 000000000000..050a63e92fd6
--- /dev/null
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/no-nested-deprecated-warnings.patch
@@ -0,0 +1,22 @@
+Description: Get rid of recursive deprecated warnings.
+ As is, gcc gives warnings when a function with the
+ deprecated attribute calls another function with
+ the deprecated attribute.
+ See http://stackoverflow.com/questions/13459602/how-can-i-get-rid-of-deprecated-warnings-in-deprecated-functions-in-gcc
+
+Author: James Kuszmaul <jbkuszmaul@wpi.edu>
+
+--
+
+--- gcc-armel-4.9.1.orig/gcc/tree.c
++++ gcc-armel-4.9.1/gcc/tree.c
+@@ -12063,6 +12063,9 @@ warn_deprecated_use (tree node, tree attr)
+   if (node == 0 || !warn_deprecated_decl)
+     return;
+
++  if (current_function_decl && TREE_DEPRECATED(current_function_decl))
++    return;
++
+   if (!attr)
+     {
+       if (DECL_P (node))
