From: "Doro Rose" <doroerose@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb: 4.0.12 -> 4.2.5. Removed scons related adjustments.
Date: Sun, 05 Apr 2020 06:29:06 +0000
Message-ID: <84320.patch.d4898f47a799@nixpkgs.nixlore.dev>
In-Reply-To: <84320@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320/commits/d4898f47a799ac5f3cf9cdbb628c350d78bfe79a
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/scons3/common.nix    | 34 --------
 .../tools/build-managers/scons3/default.nix   | 14 ----
 .../scons3/print-statements.patch             | 13 ---
 .../tools/build-managers/scons3/setup-hook.sh | 84 -------------------
 pkgs/servers/nosql/mongodb/mongodb.nix        | 11 +--
 pkgs/top-level/all-packages.nix               |  3 -
 6 files changed, 6 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/scons3/common.nix
 delete mode 100644 pkgs/development/tools/build-managers/scons3/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/scons3/print-statements.patch
 delete mode 100644 pkgs/development/tools/build-managers/scons3/setup-hook.sh

diff --git a/pkgs/development/tools/build-managers/scons3/common.nix b/pkgs/development/tools/build-managers/scons3/common.nix
deleted file mode 100644
index 05bc478a6eb2..000000000000
--- a/pkgs/development/tools/build-managers/scons3/common.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ version, sha256 }:
-
-{ stdenv, fetchurl, python35Packages }:
-
-let name = "scons";
-in python35Packages.buildPythonApplication {
-  name = "${name}-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/scons/${name}-${version}.tar.gz";
-    inherit sha256;
-  };
-
-  # Fix a regression in 3.0.0 (causes build errors for some packages)
-  patches = stdenv.lib.optional (version == "3.0.0") ./print-statements.patch;
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with stdenv.lib; {
-    homepage = http://scons.org/;
-    description = "An improved, cross-platform substitute for Make";
-    license = licenses.mit;
-    longDescription = ''
-      SCons is an Open Source software construction tool. Think of
-      SCons as an improved, cross-platform substitute for the classic
-      Make utility with integrated functionality similar to
-      autoconf/automake and compiler caches such as ccache. In short,
-      SCons is an easier, more reliable and faster way to build
-      software.
-    '';
-    platforms = platforms.all;
-    maintainers = [ maintainers.primeos ];
-  };
-}
diff --git a/pkgs/development/tools/build-managers/scons3/default.nix b/pkgs/development/tools/build-managers/scons3/default.nix
deleted file mode 100644
index 0afe2fbe9281..000000000000
--- a/pkgs/development/tools/build-managers/scons3/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ callPackage }:
-
-let
-  mkScons = args: callPackage (import ./common.nix args) { };
-in {
-  scons_3_0_1 = mkScons {
-    version = "3.0.1";
-    sha256 = "0wzid419mlwqw9llrg8gsx4nkzhqy16m4m40r0xnh6cwscw5wir4";
-  };
-  scons_latest = mkScons {
-    version = "3.1.2";
-    sha256 = "1yzq2gg9zwz9rvfn42v5jzl3g4qf1khhny6zfbi2hib55zvg60bq";
-  };
-}
diff --git a/pkgs/development/tools/build-managers/scons3/print-statements.patch b/pkgs/development/tools/build-managers/scons3/print-statements.patch
deleted file mode 100644
index a963bf78abab..000000000000
--- a/pkgs/development/tools/build-managers/scons3/print-statements.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/engine/SCons/Script/SConscript.py b/src/engine/SCons/Script/SConscript.py
-index 558e28f9..8fea9c4d 100644
---- src/engine/SCons/Script/SConscript.py
-+++ src/engine/SCons/Script/SConscript.py
-@@ -5,8 +5,6 @@
- 
- """
- 
--from __future__ import print_function
--
- #
- # __COPYRIGHT__
- #
diff --git a/pkgs/development/tools/build-managers/scons3/setup-hook.sh b/pkgs/development/tools/build-managers/scons3/setup-hook.sh
deleted file mode 100644
index 0b908f68286b..000000000000
--- a/pkgs/development/tools/build-managers/scons3/setup-hook.sh
+++ /dev/null
@@ -1,84 +0,0 @@
-sconsBuildPhase() {
-    runHook preBuild
-
-    if [ -n "$prefix" ]; then
-        mkdir -p "$prefix"
-    fi
-
-    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
-        buildFlags="${prefixKey:-prefix=}$prefix $buildFlags"
-    fi
-
-    local flagsArray=(
-      ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
-      $sconsFlags ${sconsFlagsArray[@]}
-      $buildFlags ${buildFlagsArray[@]}
-    )
-
-    echoCmd 'build flags' "${flagsArray[@]}"
-    scons "${flagsArray[@]}"
-
-    runHook postBuild
-}
-
-sconsInstallPhase() {
-    runHook preInstall
-
-    if [ -n "$prefix" ]; then
-        mkdir -p "$prefix"
-    fi
-
-    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
-        installFlags="${prefixKey:-prefix=}$prefix $installFlags"
-    fi
-
-    local flagsArray=(
-        $sconsFlags ${sconsFlagsArray[@]}
-        $installFlags ${installFlagsArray[@]}
-        ${installTargets:-install}
-    )
-
-    echoCmd 'install flags' "${flagsArray[@]}"
-    scons "${flagsArray[@]}"
-
-    runHook postInstall
-}
-
-sconsCheckPhase() {
-    runHook preCheck
-
-    if [ -z "${checkTarget:-}" ]; then
-        if scons -n check >/dev/null 2>&1; then
-            checkTarget=check
-        elif scons -n test >/dev/null 2>&1; then
-            checkTarget=test
-        fi
-    fi
-
-    if [ -z "${checkTarget:-}" ]; then
-        echo "no check/test target found, doing nothing"
-    else
-        local flagsArray=(
-            ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
-            $sconsFlags ${sconsFlagsArray[@]}
-            ${checkFlagsArray[@]}
-        )
-
-        echoCmd 'check flags' "${flagsArray[@]}"
-        scons "${flagsArray[@]}"
-    fi
-
-    runHook postCheck
-}
-
-if [ -z "${buildPhase-}" ]; then
-    buildPhase=sconsBuildPhase
-fi
-
-if [ -z "${dontUseSconsInstall-}" -a -z "${installPhase-}" ]; then
-    installPhase=sconsInstallPhase
-fi
-
-if [ -z "${checkPhase-}" ]; then
-    checkPhase=sconsCheckPhase
-fi
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 5f51189434d7..c447eba9a14b 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, scons, boost, gperftools, pcre-cpp, snappy, zlib, libyamlcpp
-, sasl, openssl, libpcap, python27, python35, curl, Security, CoreFoundation, cctools }:
+, sasl, openssl, libpcap, python27, python3, curl, Security, CoreFoundation, cctools }:
 
 # Note:
 # The command line tools are written in Go as part of a different package (mongodb-tools)
@@ -13,15 +13,16 @@ with stdenv.lib;
 
 let
   ifdef = if versionAtLeast version "4.2.5"
-          then { python = python35.withPackages (ps: with ps; [ pyyaml typing cheetah3 psutil setuptools ]);
+          then { python = python3.withPackages (ps: with ps; [ pyyaml cheetah3 psutil setuptools ]);
+                 scons = scons;
                  mozjsVersion = "60";
                  mozjsReplace = "defined(HAVE___SINCOS)";
                }
           else { python = python27.withPackages (ps: with ps; [ pyyaml typing cheetah ]);
+                 scons = scons.py2;
                  mozjsVersion = "45";
                  mozjsReplace = "defined(HAVE_SINCOS)";
                };
-  python = ifdef.python;
   system-libraries = [
     "boost"
     "pcre"
@@ -44,7 +45,7 @@ in stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ scons.py2 ];
+  nativeBuildInputs = [ ifdef.scons ];
   buildInputs = [
     boost
     curl
@@ -53,7 +54,7 @@ in stdenv.mkDerivation rec {
     libyamlcpp
     openssl
     pcre-cpp
-    python
+    ifdef.python
     sasl
     snappy
     zlib
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfdcd41278dc..99f92b543df8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11093,9 +11093,6 @@ in
   sconsPackages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons { });
   scons = sconsPackages.scons_latest;
 
-  scons3Packages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons3 { });
-  scons3 = scons3Packages.scons_latest;
-
   mill = callPackage ../development/tools/build-managers/mill { };
 
   sbt = callPackage ../development/tools/build-managers/sbt { };
