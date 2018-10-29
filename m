From: "David Costa" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: fix "play" subcommand
Date: Mon, 29 Oct 2018 20:08:47 +0000
Message-ID: <49422.patch.a68234bd7d62@nixpkgs.nixlore.dev>
In-Reply-To: <49422@nixpkgs.nixlore.dev>
References: <49422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49422/commits/a68234bd7d6298d67b414bdd80e244f7d51119fb
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(backport of commit 473c890034e8d25278a52157ce230b77c82f3116)
---
 pkgs/development/compilers/crystal/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index aa1c85ebcb00..6e344231afa3 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, makeWrapper
-, boehmgc, libatomic_ops, pcre, libevent, libiconv, llvm, clang, which }:
+, boehmgc, libatomic_ops, pcre, libevent, libiconv, llvm, clang, which
+, openssl, zlib }:
 
 stdenv.mkDerivation rec {
   name = "crystal-${version}";
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
 
   # crystal on Darwin needs libiconv to build
   libs = [
-    boehmgc libatomic_ops pcre libevent
+    boehmgc libatomic_ops pcre libevent openssl zlib
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
     libiconv
   ];
