From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] rust: Don't force gcc6
Date: Sun, 07 Apr 2019 06:35:22 +0000
Message-ID: <59098.patch.54e908237550@nixpkgs.nixlore.dev>
In-Reply-To: <59098@nixpkgs.nixlore.dev>
References: <59098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59098/commits/54e908237550b95080d262143c121f064dbd6ff0
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 3a6ce5821d91..47df7e716dc1 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -2,7 +2,6 @@
 , buildPackages
 , newScope, callPackage
 , CoreFoundation, Security
-, gcc6
 }: rec {
   makeRustPlatform = { rustc, cargo, ... }: {
     rust = {
@@ -49,19 +48,15 @@
       buildRustPackages = buildPackages.rust.packages.stable;
       # Analogous to stdenv
       rustPlatform = makeRustPlatform self.buildRustPackages;
-      rustc = self.callPackage ./rustc.nix ({
+      rustc = self.callPackage ./rustc.nix {
         # Use boot package set to break cycle
         rustPlatform = bootRustPlatform;
-      } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-        stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
-      });
-      cargo = self.callPackage ./cargo.nix ({
+      };
+      cargo = self.callPackage ./cargo.nix {
         # Use boot package set to break cycle
         rustPlatform = bootRustPlatform;
         inherit CoreFoundation Security;
-      } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
-        stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
-      });
+      };
     });
   };
 }
