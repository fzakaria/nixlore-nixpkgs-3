From: "wmertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable SWIG on Darwin
Date: Sun, 20 Apr 2014 05:47:39 +0000
Message-ID: <2326.patch.472108dce294@nixpkgs.nixlore.dev>
In-Reply-To: <2326@nixpkgs.nixlore.dev>
References: <2326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2326/commits/472108dce294c6008238acc583b2824f13df6b2c
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified on OS X 10.9.2 to build and check, dependents build fine too.
---
 pkgs/development/tools/misc/swig/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/swig/default.nix b/pkgs/development/tools/misc/swig/default.nix
index d489feba4dc5..a02fa16f982b 100644
--- a/pkgs/development/tools/misc/swig/default.nix
+++ b/pkgs/development/tools/misc/swig/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, boost }:
+{ stdenv, fetchurl, boost, tcl }:
 
 stdenv.mkDerivation rec {
   name = "swig-1.3.40";
@@ -8,8 +8,6 @@ stdenv.mkDerivation rec {
     sha256 = "02dc8g8wy75nd2is1974rl24c6mdl0ai1vszs1xpg9nd7dlv6i8r";
   };
 
-  #buildInputs = [ boost ]; # needed for `make check'
-
   /* The test suite fails this way:
 
       building python_cpp
@@ -18,8 +16,13 @@ stdenv.mkDerivation rec {
       make[1]: *** [li_boost_shared_ptr.cpptest] Error 134
 
      This may be an uninitialized mutex or mutexattr or something.
+
+     UPDATE: On Darwin this runs fine with doCheck = true
    */
   doCheck = false;
+  # 'make check' uses boost and tcl
+  buildInputs = if doCheck then [ boost tcl ] else [];
+
 
   meta = {
     description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";
@@ -39,7 +42,7 @@ stdenv.mkDerivation rec {
     # Licensing is a mess: http://www.swig.org/Release/LICENSE .
     license = "BSD-style";
 
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
 
     maintainers = [ ];
   };
