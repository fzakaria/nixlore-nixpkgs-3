From: "Brendan Long" <self@brendanlong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: Update to version 1.4.1.
Date: Thu, 15 Jan 2015 23:37:15 +0000
Message-ID: <5797.patch.442acc49cc2b@nixpkgs.nixlore.dev>
In-Reply-To: <5797@nixpkgs.nixlore.dev>
References: <5797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5797/commits/442acc49cc2b311e5660a3152c70697c8b604c15
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had to fix the code that was trying to make sure the go-* folders get renamed to just "go".
---
 pkgs/development/compilers/go/1.4.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
index b1437da0e733..45fd8e117b22 100644
--- a/pkgs/development/compilers/go/1.4.nix
+++ b/pkgs/development/compilers/go/1.4.nix
@@ -6,8 +6,8 @@ let
   loaderArm = "${glibc}/lib/ld-linux.so.3";
   srcs = {
     golang = fetchurl {
-      url = https://storage.googleapis.com/golang/go1.4.src.tar.gz;
-      sha1 = "6a7d9bd90550ae1e164d7803b3e945dc8309252b";
+      url = https://github.com/golang/go/archive/go1.4.1.tar.gz;
+      sha256 = "1q21i08nymy30vszbcah8l8yjxm32x2wmjs44kn2x2r4556y1mgi";
     };
     tools = fetchgit {
       url = https://github.com/golang/tools.git;
@@ -18,7 +18,7 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "go-1.4";
+  name = "go-1.4.1";
 
   src = srcs.golang;
 
@@ -31,10 +31,6 @@ stdenv.mkDerivation {
     mkdir -p $out/share
     cd $out/share
   '';
-  postUnpack = ''
-    mkdir -p $out/share/go/src/golang.org/x
-    cp -rv --no-preserve=mode,ownership ${srcs.tools} $out/share/go/src/golang.org/x/tools
-  '';
 
   prePatch = ''
     # Ensure that the source directory is named go
@@ -42,6 +38,10 @@ stdenv.mkDerivation {
     if [ ! -d go ]; then
       mv * go
     fi
+
+    mkdir -p $out/share/go/src/golang.org/x
+    cp -r --no-preserve=mode,ownership ${srcs.tools} $out/share/go/src/golang.org/x/tools
+
     cd go
     patchShebangs ./ # replace /bin/bash
 
