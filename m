From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: support for libcxx and specific clang version
Date: Mon, 24 Oct 2016 18:38:39 +0000
Message-ID: <19834.patch.2970659bb1ec@nixpkgs.nixlore.dev>
In-Reply-To: <19834@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834/commits/2970659bb1ec0b5e53efa6c802c6c13fe043cc25
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 19 ++++++++++++++-----
 pkgs/top-level/all-packages.nix              |  6 ++++++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 6adcce45d808..95bf1383241b 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, icu, expat, zlib, bzip2, python, fixDarwinDylibNames, libiconv
+{ stdenv, fetchurl, icu, expat, zlib, bzip2, python, fixDarwinDylibNames, libiconv, llvmPackages
 , toolset ? if stdenv.cc.isClang then "clang" else null
 , enableRelease ? true
 , enableDebug ? false
@@ -8,6 +8,7 @@
 , enableStatic ? !enableShared
 , enablePIC ? false
 , enableExceptions ? false
+, enableLibcxx ? false
 , taggedLayout ? ((enableRelease && enableDebug) || (enableSingleThreaded && enableMultiThreaded) || (enableShared && enableStatic))
 , patches ? null
 , mpi ? null
@@ -40,12 +41,19 @@ let
   # To avoid library name collisions
   layout = if taggedLayout then "tagged" else "system";
 
+  libcxxflags = if enableLibcxx then
+                  "-nostdinc++ -I${llvmPackages.libcxx}/include/c++/v1"
+                else
+                  "";
+
   cflags = if enablePIC && enableExceptions then
-             "cflags=\"-fPIC -fexceptions\" cxxflags=-fPIC linkflags=-fPIC"
+             "cflags=\"-fPIC -fexceptions ${libcxxflags}\" cxxflags=-fPIC linkflags=-fPIC"
            else if enablePIC then
-             "cflags=-fPIC cxxflags=-fPIC linkflags=-fPIC"
+             "cflags=\"-fPIC ${libcxxflags}\" cxxflags=-fPIC linkflags=-fPIC"
            else if enableExceptions then
-             "cflags=-fexceptions"
+             "cflags=\"-fexceptions ${libcxxflags}\""
+           else if (libcxxflags!="") then
+             "cflags=\"${libcxxflags}\""
            else
              "";
 
@@ -148,7 +156,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ expat zlib bzip2 libiconv ]
     ++ stdenv.lib.optionals (! stdenv ? cross) [ python icu ]
-    ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
+    ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames
+    ++ stdenv.lib.optional (toolset == "clang") [ llvmPackages.clang ];
 
   configureScript = "./bootstrap.sh";
   configureFlags = commonConfigureFlags
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 074b601fdaa2..2d198d440179 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6570,6 +6570,12 @@ in
   boost155 = callPackage ../development/libraries/boost/1.55.nix { };
   boost159 = callPackage ../development/libraries/boost/1.59.nix { };
   boost160 = callPackage ../development/libraries/boost/1.60.nix { };
+  boost160clang38 = callPackage ../development/libraries/boost/1.60.nix {
+    llvmPackages = llvmPackages_38;
+    toolset = "clang";
+    enableLibcxx = true;
+  };
+
   boost = boost160;
 
   boost_process = callPackage ../development/libraries/boost-process { };
