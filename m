From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdk: use `placeholder` for jdk.home
Date: Fri, 27 Dec 2019 08:27:27 +0000
Message-ID: <76571.patch.203a8d12be0c@nixpkgs.nixlore.dev>
In-Reply-To: <76571@nixpkgs.nixlore.dev>
References: <76571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76571/commits/203a8d12be0cf5609ef762114bbf48fa2b786aeb
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it used non-fixpointed derivation, which brought old derivation
into closure during overrides.

Fixes https://discourse.nixos.org/t/how-do-you-discover-the-override-attributes-for-a-derivation/5214
However doesn't fix this same problem for `oraclejdk` and `adoptopenjdk-bin`,
because those use also self-link for `passthru.jre`.
---
 .../compilers/adoptopenjdk-bin/jdk-linux-base.nix     |  2 +-
 pkgs/development/compilers/graalvm/default.nix        |  2 +-
 .../compilers/graalvm/enterprise-edition.nix          | 11 ++++-------
 pkgs/development/compilers/jetbrains-jdk/default.nix  |  6 +++---
 .../compilers/oraclejdk/jdk-linux-base.nix            |  2 +-
 5 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
index fe38f2b21633..a7ecc20d9403 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
@@ -66,7 +66,7 @@ let result = stdenv.mkDerivation rec {
   # FIXME: use multiple outputs or return actual JRE package
   passthru.jre = result;
 
-  passthru.home = result;
+  passthru.home = placeholder "out";
 
   meta = with stdenv.lib; {
     license = licenses.gpl2Classpath;
diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 11a94ebcce59..985392672e73 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -399,7 +399,7 @@ in rec {
     '';
 
     enableParallelBuilding = true;
-    passthru.home = graalvm8;
+    passthru.home = placeholder "out";
 
     meta = with stdenv.lib; {
       homepage = https://github.com/oracle/graal;
diff --git a/pkgs/development/compilers/graalvm/enterprise-edition.nix b/pkgs/development/compilers/graalvm/enterprise-edition.nix
index e180455cb7cd..92bf3749b390 100644
--- a/pkgs/development/compilers/graalvm/enterprise-edition.nix
+++ b/pkgs/development/compilers/graalvm/enterprise-edition.nix
@@ -1,7 +1,6 @@
 { stdenv, requireFile, perl, unzip, glibc, zlib, gdk-pixbuf, xorg, glib, fontconfig, freetype, cairo, pango, gtk3, gtk2, ffmpeg, libGL, atk, alsaLib, libav_0_8, setJavaClassPath }:
 
-let
-  graalvm8-ee = stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
     pname = "graalvm8-ee";
     version = "19.2.0";
     srcs = [
@@ -92,7 +91,7 @@ let
     '';
 
     propagatedBuildInputs = [ setJavaClassPath zlib ]; # $out/bin/native-image needs zlib to build native executables
-    
+
     doInstallCheck = true;
     installCheckPhase = ''
       echo ${stdenv.lib.escapeShellArg ''
@@ -119,7 +118,7 @@ let
       ./helloworld | fgrep 'Hello World'
     '';
 
-    passthru.home = graalvm8-ee;
+    passthru.home = placeholder "out";
 
     meta = with stdenv.lib; {
       homepage = https://www.graalvm.org/;
@@ -128,6 +127,4 @@ let
       maintainers = with maintainers; [ volth hlolli ];
       platforms = [ "x86_64-linux" ];
     };
-  };
-in
-  graalvm8-ee
+}
\ No newline at end of file
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 276b9ae150a0..fc2cd5c962aa 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -5,7 +5,7 @@
 # TODO: Investigate building from source instead of patching binaries.
 # TODO: Binary patching for not just x86_64-linux but also x86_64-darwin i686-linux
 
-let drv = stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "jetbrainsjdk";
   version = "485.1";
 
@@ -47,7 +47,7 @@ let drv = stdenv.mkDerivation rec {
     libX11 libXext libXtst libXi libXp libXt libXrender libXxf86vm
   ])) + ":${placeholder "out"}/lib/jli");
 
-  passthru.home = drv;
+  passthru.home = placeholder "out";
 
   meta = with stdenv.lib; {
     description = "An OpenJDK fork to better support Jetbrains's products.";
@@ -67,4 +67,4 @@ let drv = stdenv.mkDerivation rec {
     maintainers = with maintainers; [ edwtjo ];
     platforms = with platforms; [ "x86_64-linux" "x86_64-darwin" ];
   };
-}; in drv
+}
diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
index a96e703b28cf..b4efa7509431 100644
--- a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
@@ -192,7 +192,7 @@ let result = stdenv.mkDerivation rec {
 
   passthru.jre = result; # FIXME: use multiple outputs or return actual JRE package
 
-  passthru.home = result;
+  passthru.home = placeholder "out";
 
   passthru.architecture = architecture;
 
