From: "Mihaly Barasz" <klao@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libc: set the 'zonedir' from tzdata package
Date: Tue, 29 Apr 2014 14:45:29 +0000
Message-ID: <2447.patch.32175d03b433@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447/commits/32175d03b433fcf298a6dbf30d09a7249c5f267d
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future this will allow us not to set $TZDIR globally.
---
 pkgs/development/libraries/glibc/2.19/common.nix  | 7 ++++++-
 pkgs/development/libraries/glibc/2.19/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.19/common.nix b/pkgs/development/libraries/glibc/2.19/common.nix
index b153d91934b3..08b557d91567 100644
--- a/pkgs/development/libraries/glibc/2.19/common.nix
+++ b/pkgs/development/libraries/glibc/2.19/common.nix
@@ -3,7 +3,8 @@
 
 cross:
 
-{ name, fetchurl, fetchgit ? null, stdenv, installLocales ? false
+{ name, fetchurl, fetchgit ? null, stdenv, tzdata
+, installLocales ? false
 , gccCross ? null, kernelHeaders ? null
 , machHeaders ? null, hurdHeaders ? null, libpthreadHeaders ? null
 , mig ? null
@@ -68,6 +69,10 @@ stdenv.mkDerivation ({
     # nscd needs libgcc, and we don't want it dynamically linked
     # because we don't want it to depend on bootstrap-tools libs.
     echo "LDFLAGS-nscd += -static-libgcc" >> nscd/Makefile
+
+    # There is no 'zonedir' configure option, so we have to add
+    # it to 'configparms'.
+    echo "zonedir = ${tzdata}/share/zoneinfo" >> configparms
   '';
 
   configureFlags =
diff --git a/pkgs/development/libraries/glibc/2.19/default.nix b/pkgs/development/libraries/glibc/2.19/default.nix
index 52a94bd0a0d5..f70f98b05737 100644
--- a/pkgs/development/libraries/glibc/2.19/default.nix
+++ b/pkgs/development/libraries/glibc/2.19/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchgit ? null, kernelHeaders
+{ stdenv, fetchurl, fetchgit ? null, kernelHeaders, tzdata
 , machHeaders ? null, hurdHeaders ? null, libpthreadHeaders ? null
 , mig ? null
 , installLocales ? true
@@ -21,7 +21,7 @@ in
       + stdenv.lib.optionalString withGd "-gd";
 
     inherit fetchurl fetchgit stdenv kernelHeaders installLocales
-      profilingLibraries gccCross withGd gd libpng;
+      profilingLibraries gccCross withGd gd libpng tzdata;
 
     builder = ./builder.sh;
 
