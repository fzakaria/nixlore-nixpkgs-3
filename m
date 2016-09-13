From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghdl: use fetchFromGitHub
Date: Tue, 13 Sep 2016 17:35:08 +0000
Message-ID: <18566.patch.d5ffca88295c@nixpkgs.nixlore.dev>
In-Reply-To: <18566@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566/commits/d5ffca88295c9f10be37b8719546b1b486860039
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason the sha256 changed...
---
 pkgs/development/compilers/ghdl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
index 56d778f4f1c6..ff772864e625 100644
--- a/pkgs/development/compilers/ghdl/default.nix
+++ b/pkgs/development/compilers/ghdl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, gnat, zlib, llvm_35, ncurses, clang, flavour ? "mcode" }:
+{ stdenv, fetchFromGitHub, gnat, zlib, llvm_35, ncurses, clang, flavour ? "mcode" }:
 
 # mcode only works on x86, while the llvm flavour works on both x86 and x86_64.
 
@@ -13,9 +13,11 @@ in
 stdenv.mkDerivation rec {
   name = "ghdl-${flavour}-${version}";
 
-  src = fetchurl {
-    url = "https://github.com/tgingold/ghdl/archive/v${version}.tar.gz";
-    sha256 = "09yvgqyglbakd74v2dgr470clzm744i232nixyffcds55vkij5da";
+  src = fetchFromGitHub {
+    owner = "tgingold";
+    repo = "ghdl";
+    rev = "v${version}";
+    sha256 = "0g72rk2yzr0lrpncq2c1qcv71w3mi2hjq84r1yzgjr6d0qm87r2a";
   };
 
   buildInputs = [ gnat zlib ] ++ optionals (flavour == "llvm") [ clang ncurses ];
