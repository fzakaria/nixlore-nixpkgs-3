From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/80] Use cross-compiled ar in go1.4 bootstrap
Date: Thu, 23 May 2019 20:55:21 +0000
Message-ID: <61972.patch.05f23dbab98e@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/05f23dbab98edd0004587c945e762c3fa5dbd706
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.4.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
index 40fd3f15786b..85c73c6553ac 100644
--- a/pkgs/development/compilers/go/1.4.nix
+++ b/pkgs/development/compilers/go/1.4.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, fetchpatch, tzdata, iana-etc, libcCross
+C{ stdenv, lib, fetchurl, fetchpatch, tzdata, iana-etc, libcCross
 , pkgconfig
 , pcre
 , Security }:
@@ -139,6 +139,7 @@ stdenv.mkDerivation rec {
   # The go build actually checks for CC=*/clang and does something different, so we don't
   # just want the generic `cc` here.
   CC = if stdenv.isDarwin then "clang" else "cc";
+  AR = "${stdenv.cc.targetPrefix}ar";
 
   installPhase = ''
     mkdir -p "$out/bin"
