From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] xcode: use libdmg-hfsplus for extraction instead of xpwn
Date: Thu, 22 Mar 2018 02:55:10 +0000
Message-ID: <37606.patch.ac695537c552@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/ac695537c55272d74e93cf9887f4729543ec8c5b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* xpwn is primarily about ...xpwn.  Understandable :).
* libdmg-hfsplus focuses on dmg, hfs, hdutil tools
* Generally same authors, at least in terms of "upstream".

The tools are the same, just nothing else included.

Motivation for this is to allow unpacking xcode on Linux,
instead of the current behavior of crashing.

There are multiple forks of this but this is the only
one that works successfully on Linux.

Also, specify tools as nativeBuildInputs.
---
 pkgs/os-specific/darwin/xcode/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index d3a9ec012ebf..7a9aeb8c3b24 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, requireFile, xpwn }:
+{ stdenv, requireFile, libdmg-hfsplus }:
 
 with stdenv.lib;
 
@@ -17,13 +17,15 @@ in stdenv.mkDerivation rec {
   phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];
   outputs = [ "out" "toolchain" ];
 
+  nativeBuildInputs = [ libdmg-hfsplus ];
+
 
   unpackCmd = let
     basePath = "Xcode.app/Contents/Developer/Platforms/MacOSX.platform";
     sdkPath = "${basePath}/Developer/SDKs";
   in ''
-    ${xpwn}/bin/dmg extract "$curSrc" main.hfs > /dev/null
-    ${xpwn}/bin/hfsplus main.hfs extractall "${sdkPath}" > /dev/null
+    dmg extract "$curSrc" main.hfs > /dev/null
+    hfsplus main.hfs extractall "${sdkPath}" > /dev/null
   '';
 
   setSourceRoot = "sourceRoot=MacOSX${osxVersion}.sdk";
@@ -38,7 +40,7 @@ in stdenv.mkDerivation rec {
 
     mkdir -p "$toolchain"
     pushd "$toolchain"
-    ${xpwn}/bin/hfsplus "$(dirs +1)/../main.hfs" extractall \
+    hfsplus "$(dirs +1)/../main.hfs" extractall \
       Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr \
       > /dev/null
     popd
