From: "Robin Gloster" <robin@loc-com.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustfmt: fix build
Date: Fri, 25 Sep 2015 12:34:46 +0000
Message-ID: <10055.patch.4ed66c9f02de@nixpkgs.nixlore.dev>
In-Reply-To: <10055@nixpkgs.nixlore.dev>
References: <10055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10055/commits/4ed66c9f02de8722586f08371a1b202d2ef2b723
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustfmt now needs to have llvm in its buildInputs since rust does not bundle it
and rustfmt needs to link to it.
---
 pkgs/development/tools/rust/rustfmt/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustfmt/default.nix b/pkgs/development/tools/rust/rustfmt/default.nix
index 1a2bf7ac01ce..95818a323d68 100644
--- a/pkgs/development/tools/rust/rustfmt/default.nix
+++ b/pkgs/development/tools/rust/rustfmt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, rustUnstable, makeWrapper }:
+{ stdenv, fetchgit, rustUnstable, makeWrapper, llvmPackages_37 }:
 
 with rustUnstable;
 
@@ -10,6 +10,8 @@ buildRustPackage rec {
     sha256 = "0q72mfj2ph2n4cd0cs4p2mpyr2ixd6ss607kjlgfinjv6klk1i3b";
   };
 
+  buildInputs = [ llvmPackages_37.llvm ];
+
   depsSha256 = "13i9qaia1wn18lgfl69rrxw7b24bq1bpqhdck2jzxpv3wi2xshlw";
 
   meta = with stdenv.lib; {
