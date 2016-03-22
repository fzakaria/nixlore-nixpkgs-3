From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigloo: 4.1a-2 -> 4.2c
Date: Tue, 22 Mar 2016 14:37:35 +0000
Message-ID: <14119.patch.ea4ca3331b75@nixpkgs.nixlore.dev>
In-Reply-To: <14119@nixpkgs.nixlore.dev>
References: <14119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14119/commits/ea4ca3331b75b38fd84cc35b718fcd57e493ac66
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bigloo/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
index 3599ff750c26..9f6ba183b140 100644
--- a/pkgs/development/compilers/bigloo/default.nix
+++ b/pkgs/development/compilers/bigloo/default.nix
@@ -1,14 +1,16 @@
-{ fetchurl, stdenv, gmp }:
+{ stdenv, fetchurl, autoconf, automake, libtool, gmp }:
 
 stdenv.mkDerivation rec {
   name = "bigloo-${version}";
-  version = "4.1a-2";
+  version = "4.2c";
 
   src = fetchurl {
     url = "ftp://ftp-sop.inria.fr/indes/fp/Bigloo/bigloo${version}.tar.gz";
-    sha256 = "09yrz8r0jpj7bda39fdxzrrdyhi851nlfajsyf0b6jxanz6ygcjx";
+    sha256 = "02yi1g0xgs8priwk4hmj6b4l8icq05lri36xa1nv69j38yzldchg";
   };
 
+  nativeBuildInputs = [ autoconf automake libtool ];
+
   propagatedBuildInputs = [ gmp ];
 
   preConfigure =
