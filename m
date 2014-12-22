From: "Rico Huijbers" <rix0rrr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make dmd build on OS X 10.9
Date: Mon, 22 Dec 2014 19:41:30 +0000
Message-ID: <5439.patch.0a91ae02e3bc@nixpkgs.nixlore.dev>
In-Reply-To: <5439@nixpkgs.nixlore.dev>
References: <5439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5439/commits/0a91ae02e3bcc6cc6df23d4843aa432772db9f04
X-GitHub-Login: rix0rrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace explicit reference to 'g++' with the $CXX variable.
- Don't try to compile for 10.3 (rpath reference doesn't work there),
  but instead just target current OS X version.
- Don't explicitly copy from 'linux' build path, but whatever's there.
---
 pkgs/development/compilers/dmd/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index c48d74249e19..19659d3f7d2f 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation {
 
   buildPhase = ''
       cd src/dmd
+      # Use whatever compiler Nix provides
+      sed 's/HOST_CC=g++/HOST_CC=''${CXX}/g' -i  posix.mak
+      # Don't try to target any other environment than the current
+      sed 's/export MACOSX_DEPLOYMENT_TARGET=10.3//g' -i posix.mak
       make -f posix.mak INSTALL_DIR=$out
       export DMD=$PWD/dmd
       cd ../druntime
@@ -35,7 +39,7 @@ stdenv.mkDerivation {
       cd ../phobos
       mkdir $out/lib
       ${let bits = if stdenv.is64bit then "64" else "32"; in
-      "cp generated/linux/release/${bits}/libphobos2.a $out/lib"
+      "cp generated/*/release/${bits}/libphobos2.a $out/lib"
       }
 
       cp -r std $out/include/d2
