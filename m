From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: simplify src fetching
Date: Thu, 17 Dec 2026 12:49:14 +0000
Message-ID: <603757.patch.2aa788930512@nixpkgs.nixlore.dev>
In-Reply-To: <603757@nixpkgs.nixlore.dev>
References: <603757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603757/commits/2aa78893051235bf0e2f3507512205268fbf14f6
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Download release archives using `fetchzip` rather than downloading from
the Git repository.  Notably, this allows us to use the pre-generated
.crossgcc-version file included in the release tarball rather than
needing complicated postFetch code to generate it ourselves.

This does change the version that's reported: upstream calculates the
crossgcc version based on the latest commit in the crossgcc
subdirectory, while our code was calculating it based on the latest
commit in the whole repository.
---
 .../tools/misc/coreboot-toolchain/default.nix | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 59263c1aea1c..3664f633d63f 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -1,8 +1,4 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-}:
+{ lib, callPackage }:
 let
   common =
     arch:
@@ -11,9 +7,8 @@ let
         bison,
         callPackage,
         curl,
-        fetchgit,
+        fetchzip,
         flex,
-        getopt,
         git,
         gnat14,
         gcc14,
@@ -28,16 +23,9 @@ let
         pname = "coreboot-toolchain-${arch}";
         version = "26.09";
 
-        src = fetchgit {
-          url = "https://review.coreboot.org/coreboot";
-          rev = finalAttrs.version;
-          hash = "sha256-4NA1T7o/pWobo08B89VyuITaYkMVq5e+bTBys07BnrE=";
-          fetchSubmodules = false;
-          leaveDotGit = true;
-          postFetch = ''
-            PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
-            rm -rf $out/.git
-          '';
+        src = fetchzip {
+          url = "https://coreboot.org/releases/coreboot-${finalAttrs.version}.tar.xz";
+          hash = "sha256-QnX9Ur0J9vxQQ3BdQDcqqEO3+5gyLgfCaGnWki6JXLM=";
         };
 
         archives = ./stable.nix;
@@ -71,7 +59,7 @@ let
         '';
 
         buildPhase = ''
-          export CROSSGCC_VERSION=$(cat .crossgcc_version)
+          export CROSSGCC_VERSION=$(cat .crossgcc-version)
           make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
         '';
 
