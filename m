From: "Doro Rose" <doroerose@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 06:29:05 +0000
Message-ID: <84320.patch.9bc6ed124597@nixpkgs.nixlore.dev>
In-Reply-To: <84320@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320/commits/9bc6ed12459773f604e842e1e226fdbfcb23779c
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cheetah3/default.nix       | 19 +++++
 .../tools/build-managers/scons3/common.nix    | 34 ++++++++
 .../tools/build-managers/scons3/default.nix   | 14 ++++
 .../scons3/print-statements.patch             | 13 +++
 .../tools/build-managers/scons3/setup-hook.sh | 84 +++++++++++++++++++
 ...asio-no-experimental-string-view-4_2.patch | 22 +++++
 .../forget-build-dependencies-4_2.patch       | 33 ++++++++
 pkgs/servers/nosql/mongodb/mongodb.nix        | 16 +++-
 pkgs/servers/nosql/mongodb/v4_2.nix           | 16 ++++
 pkgs/top-level/all-packages.nix               | 10 +++
 pkgs/top-level/python-packages.nix            |  2 +
 11 files changed, 260 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/cheetah3/default.nix
 create mode 100644 pkgs/development/tools/build-managers/scons3/common.nix
 create mode 100644 pkgs/development/tools/build-managers/scons3/default.nix
 create mode 100644 pkgs/development/tools/build-managers/scons3/print-statements.patch
 create mode 100644 pkgs/development/tools/build-managers/scons3/setup-hook.sh
 create mode 100644 pkgs/servers/nosql/mongodb/asio-no-experimental-string-view-4_2.patch
 create mode 100644 pkgs/servers/nosql/mongodb/forget-build-dependencies-4_2.patch
 create mode 100644 pkgs/servers/nosql/mongodb/v4_2.nix

diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
new file mode 100644
index 000000000000..2377ea6decd4
--- /dev/null
+++ b/pkgs/development/python-modules/cheetah3/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchurl }:
+
+buildPythonPackage rec {
+  pname = "cheetah3";
+  version = "3.2.4";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/4e/72/e6a7d92279e3551db1b68fd336fd7a6e3d2f2ec742bf486486e6150d77d2/Cheetah3-3.2.4.tar.gz";
+    sha256 = "caabb9c22961a3413ac85cd1e5525ec9ca80daeba6555f4f60802b6c256e252b";
+  };
+
+  doCheck = false; # Circular dependency
+
+  meta = {
+    homepage = http://www.cheetahtemplate.org/;
+    description = "A template engine and code generation tool";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/scons3/common.nix b/pkgs/development/tools/build-managers/scons3/common.nix
new file mode 100644
index 000000000000..05bc478a6eb2
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons3/common.nix
@@ -0,0 +1,34 @@
+{ version, sha256 }:
+
+{ stdenv, fetchurl, python35Packages }:
+
+let name = "scons";
+in python35Packages.buildPythonApplication {
+  name = "${name}-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/scons/${name}-${version}.tar.gz";
+    inherit sha256;
+  };
+
+  # Fix a regression in 3.0.0 (causes build errors for some packages)
+  patches = stdenv.lib.optional (version == "3.0.0") ./print-statements.patch;
+
+  setupHook = ./setup-hook.sh;
+
+  meta = with stdenv.lib; {
+    homepage = http://scons.org/;
+    description = "An improved, cross-platform substitute for Make";
+    license = licenses.mit;
+    longDescription = ''
+      SCons is an Open Source software construction tool. Think of
+      SCons as an improved, cross-platform substitute for the classic
+      Make utility with integrated functionality similar to
+      autoconf/automake and compiler caches such as ccache. In short,
+      SCons is an easier, more reliable and faster way to build
+      software.
+    '';
+    platforms = platforms.all;
+    maintainers = [ maintainers.primeos ];
+  };
+}
diff --git a/pkgs/development/tools/build-managers/scons3/default.nix b/pkgs/development/tools/build-managers/scons3/default.nix
new file mode 100644
index 000000000000..0afe2fbe9281
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons3/default.nix
@@ -0,0 +1,14 @@
+{ callPackage }:
+
+let
+  mkScons = args: callPackage (import ./common.nix args) { };
+in {
+  scons_3_0_1 = mkScons {
+    version = "3.0.1";
+    sha256 = "0wzid419mlwqw9llrg8gsx4nkzhqy16m4m40r0xnh6cwscw5wir4";
+  };
+  scons_latest = mkScons {
+    version = "3.1.2";
+    sha256 = "1yzq2gg9zwz9rvfn42v5jzl3g4qf1khhny6zfbi2hib55zvg60bq";
+  };
+}
diff --git a/pkgs/development/tools/build-managers/scons3/print-statements.patch b/pkgs/development/tools/build-managers/scons3/print-statements.patch
new file mode 100644
index 000000000000..a963bf78abab
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons3/print-statements.patch
@@ -0,0 +1,13 @@
+diff --git a/src/engine/SCons/Script/SConscript.py b/src/engine/SCons/Script/SConscript.py
+index 558e28f9..8fea9c4d 100644
+--- src/engine/SCons/Script/SConscript.py
++++ src/engine/SCons/Script/SConscript.py
+@@ -5,8 +5,6 @@
+ 
+ """
+ 
+-from __future__ import print_function
+-
+ #
+ # __COPYRIGHT__
+ #
diff --git a/pkgs/development/tools/build-managers/scons3/setup-hook.sh b/pkgs/development/tools/build-managers/scons3/setup-hook.sh
new file mode 100644
index 000000000000..0b908f68286b
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons3/setup-hook.sh
@@ -0,0 +1,84 @@
+sconsBuildPhase() {
+    runHook preBuild
+
+    if [ -n "$prefix" ]; then
+        mkdir -p "$prefix"
+    fi
+
+    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
+        buildFlags="${prefixKey:-prefix=}$prefix $buildFlags"
+    fi
+
+    local flagsArray=(
+      ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
+      $sconsFlags ${sconsFlagsArray[@]}
+      $buildFlags ${buildFlagsArray[@]}
+    )
+
+    echoCmd 'build flags' "${flagsArray[@]}"
+    scons "${flagsArray[@]}"
+
+    runHook postBuild
+}
+
+sconsInstallPhase() {
+    runHook preInstall
+
+    if [ -n "$prefix" ]; then
+        mkdir -p "$prefix"
+    fi
+
+    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
+        installFlags="${prefixKey:-prefix=}$prefix $installFlags"
+    fi
+
+    local flagsArray=(
+        $sconsFlags ${sconsFlagsArray[@]}
+        $installFlags ${installFlagsArray[@]}
+        ${installTargets:-install}
+    )
+
+    echoCmd 'install flags' "${flagsArray[@]}"
+    scons "${flagsArray[@]}"
+
+    runHook postInstall
+}
+
+sconsCheckPhase() {
+    runHook preCheck
+
+    if [ -z "${checkTarget:-}" ]; then
+        if scons -n check >/dev/null 2>&1; then
+            checkTarget=check
+        elif scons -n test >/dev/null 2>&1; then
+            checkTarget=test
+        fi
+    fi
+
+    if [ -z "${checkTarget:-}" ]; then
+        echo "no check/test target found, doing nothing"
+    else
+        local flagsArray=(
+            ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
+            $sconsFlags ${sconsFlagsArray[@]}
+            ${checkFlagsArray[@]}
+        )
+
+        echoCmd 'check flags' "${flagsArray[@]}"
+        scons "${flagsArray[@]}"
+    fi
+
+    runHook postCheck
+}
+
+if [ -z "${buildPhase-}" ]; then
+    buildPhase=sconsBuildPhase
+fi
+
+if [ -z "${dontUseSconsInstall-}" -a -z "${installPhase-}" ]; then
+    installPhase=sconsInstallPhase
+fi
+
+if [ -z "${checkPhase-}" ]; then
+    checkPhase=sconsCheckPhase
+fi
diff --git a/pkgs/servers/nosql/mongodb/asio-no-experimental-string-view-4_2.patch b/pkgs/servers/nosql/mongodb/asio-no-experimental-string-view-4_2.patch
new file mode 100644
index 000000000000..2a065c5f40bf
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/asio-no-experimental-string-view-4_2.patch
@@ -0,0 +1,22 @@
+--- a/src/third_party/asio-master/asio/include/asio/detail/config.hpp
++++ b/src/third_party/asio-master/asio/include/asio/detail/config.hpp
+@@ -831,20 +831,8 @@
+ #     endif // (__cplusplus >= 201402)
+ #    endif // (_LIBCPP_VERSION < 7000)
+ #   else // defined(ASIO_HAS_CLANG_LIBCXX)
+-#    if (__cplusplus >= 201402)
+-#     if __has_include(<experimental/string_view>)
+-#      define ASIO_HAS_STD_EXPERIMENTAL_STRING_VIEW 1
+-#     endif // __has_include(<experimental/string_view>)
+-#    endif // (__cplusplus >= 201402)
+ #   endif // // defined(ASIO_HAS_CLANG_LIBCXX)
+ #  endif // defined(__clang__)
+-#  if defined(__GNUC__)
+-#   if ((__GNUC__ == 4) && (__GNUC_MINOR__ >= 9)) || (__GNUC__ > 4)
+-#    if (__cplusplus >= 201402)
+-#     define ASIO_HAS_STD_EXPERIMENTAL_STRING_VIEW 1
+-#    endif // (__cplusplus >= 201402)
+-#   endif // ((__GNUC__ == 4) && (__GNUC_MINOR__ >= 9)) || (__GNUC__ > 4)
+-#  endif // defined(__GNUC__)
+ # endif // !defined(ASIO_DISABLE_STD_EXPERIMENTAL_STRING_VIEW)
+ #endif // !defined(ASIO_HAS_STD_EXPERIMENTAL_STRING_VIEW)
diff --git a/pkgs/servers/nosql/mongodb/forget-build-dependencies-4_2.patch b/pkgs/servers/nosql/mongodb/forget-build-dependencies-4_2.patch
new file mode 100644
index 000000000000..2dd8e617c162
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/forget-build-dependencies-4_2.patch
@@ -0,0 +1,33 @@
+--- a/site_scons/mongo/generators.py
++++ b/site_scons/mongo/generators.py
+@@ -34,30 +34,12 @@
+             False,
+         ),
+         (
+-            'ccflags',
+-            '$CCFLAGS',
+-            True,
+-            False,
+-        ),
+-        (
+             'cxx',
+             '$CXX_VERSION',
+             True,
+             False,
+         ),
+         (
+-            'cxxflags',
+-            '$CXXFLAGS',
+-            True,
+-            False,
+-        ),
+-        (
+-            'linkflags',
+-            '$LINKFLAGS',
+-            True,
+-            False,
+-        ),
+-        (
+             'target_arch',
+             '$TARGET_ARCH',
+             True,
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 96141f034a99..5f51189434d7 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, scons, boost, gperftools, pcre-cpp, snappy, zlib, libyamlcpp
-, sasl, openssl, libpcap, python27, curl, Security, CoreFoundation, cctools }:
+, sasl, openssl, libpcap, python27, python35, curl, Security, CoreFoundation, cctools }:
 
 # Note:
 # The command line tools are written in Go as part of a different package (mongodb-tools)
@@ -10,8 +10,18 @@ with stdenv.lib;
 , license ? stdenv.lib.licenses.sspl
 }@args:
 
+
 let
-  python = python27.withPackages (ps: with ps; [ pyyaml typing cheetah ]);
+  ifdef = if versionAtLeast version "4.2.5"
+          then { python = python35.withPackages (ps: with ps; [ pyyaml typing cheetah3 psutil setuptools ]);
+                 mozjsVersion = "60";
+                 mozjsReplace = "defined(HAVE___SINCOS)";
+               }
+          else { python = python27.withPackages (ps: with ps; [ pyyaml typing cheetah ]);
+                 mozjsVersion = "45";
+                 mozjsReplace = "defined(HAVE_SINCOS)";
+               };
+  python = ifdef.python;
   system-libraries = [
     "boost"
     "pcre"
@@ -59,7 +69,7 @@ in stdenv.mkDerivation rec {
     substituteInPlace SConstruct \
         --replace "env = Environment(" "env = Environment(ENV = os.environ,"
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
-    substituteInPlace src/third_party/mozjs-45/extract/js/src/jsmath.cpp --replace 'defined(HAVE_SINCOS)' 0
+    substituteInPlace src/third_party/mozjs-${ifdef.mozjsVersion}/extract/js/src/jsmath.cpp --replace '${ifdef.mozjsReplace}' 0
 
     substituteInPlace src/third_party/s2/s1angle.cc --replace drem remainder
     substituteInPlace src/third_party/s2/s1interval.cc --replace drem remainder
diff --git a/pkgs/servers/nosql/mongodb/v4_2.nix b/pkgs/servers/nosql/mongodb/v4_2.nix
new file mode 100644
index 000000000000..4e1e122c5b41
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/v4_2.nix
@@ -0,0 +1,16 @@
+{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
+let
+  buildMongoDB = callPackage ./mongodb.nix {
+    inherit sasl;
+    inherit boost;
+    inherit Security;
+    inherit CoreFoundation;
+    inherit cctools;
+  };
+in buildMongoDB {
+  version = "4.2.5";
+  sha256 = "0s8hzy3i8kigz2xc6s09392asxw09kp1l3al1zsl04c0j4hjnxv3";
+  patches =
+    [ ./forget-build-dependencies-4_2.patch ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4_2.patch ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8cc08e98421..cfdcd41278dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11093,6 +11093,9 @@ in
   sconsPackages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons { });
   scons = sconsPackages.scons_latest;
 
+  scons3Packages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons3 { });
+  scons3 = scons3Packages.scons_latest;
+
   mill = callPackage ../development/tools/build-managers/mill { };
 
   sbt = callPackage ../development/tools/build-managers/sbt { };
@@ -16261,6 +16264,13 @@ in
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  mongodb-4_2 = callPackage ../servers/nosql/mongodb/v4_2.nix {
+    sasl = cyrus_sasl;
+    boost = boost169;
+    inherit (darwin) cctools;
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+
   nginx-sso = callPackage ../servers/nginx-sso { };
 
   percona-server56 = callPackage ../servers/sql/percona/5.6.x.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf2585bfffe..07ec30398645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2300,6 +2300,8 @@ in {
   chart-studio = callPackage ../development/python-modules/chart-studio { };
 
   cheetah = callPackage ../development/python-modules/cheetah { };
+  
+  cheetah3 = callPackage ../development/python-modules/cheetah3 { };
 
   cherrypy = if isPy3k then
     callPackage ../development/python-modules/cherrypy { }
