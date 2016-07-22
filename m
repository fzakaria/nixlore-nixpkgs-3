From: "Michael Stone" <mistone@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin: R: provide gettext and gfortran as buildInputs on Darwin.
Date: Fri, 22 Jul 2016 19:19:21 +0000
Message-ID: <17181.patch.c1d24efd6a28@nixpkgs.nixlore.dev>
In-Reply-To: <17181@nixpkgs.nixlore.dev>
References: <17181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17181/commits/c1d24efd6a28372019b9c8cd110737b1739105dc
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #10623, many R modules fail to build on Darwin without the
libraries and compilers provided by these packages.

For more detail, please see comment:

  https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-172375342
---
 pkgs/development/r-modules/default.nix         | 1 +
 pkgs/development/r-modules/generic-builder.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 92b3dc3c71ca..00f58aecb9ad 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -8,6 +8,7 @@ let
   buildRPackage = pkgs.callPackage ./generic-builder.nix {
     inherit R;
     inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa Foundation;
+    inherit (pkgs) gettext gfortran;
   };
 
   # Generates package templates given per-repository settings
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 62883af2c737..582b8aa44dc2 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -1,11 +1,11 @@
-{ stdenv, R, libcxx, xvfb_run, utillinux, Cocoa, Foundation }:
+{ stdenv, R, libcxx, xvfb_run, utillinux, Cocoa, Foundation, gettext, gfortran }:
 
 { name, buildInputs ? [], ... } @ attrs:
 
 stdenv.mkDerivation ({
   buildInputs = buildInputs ++ [R] ++
                 stdenv.lib.optionals attrs.requireX [utillinux xvfb_run] ++
-                stdenv.lib.optionals stdenv.isDarwin [Cocoa Foundation];
+                stdenv.lib.optionals stdenv.isDarwin [Cocoa Foundation gettext gfortran];
 
   NIX_CFLAGS_COMPILE =
     stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
