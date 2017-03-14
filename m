From: "Thomas Bach" <t.bach@ilexius.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haproxy: enable pcre support
Date: Tue, 14 Mar 2017 21:38:25 +0000
Message-ID: <23901.patch.608b42ea9f19@nixpkgs.nixlore.dev>
In-Reply-To: <23901@nixpkgs.nixlore.dev>
References: <23901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23901/commits/608b42ea9f19e721a708da2bd69e234088172192
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the README: "If your system supports PCRE (Perl Compatible
Regular Expressions), then you really should build with libpcre which
is between 2 and 10 times faster than other libc implementations."
---
 pkgs/tools/networking/haproxy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index e4e68c593323..9148c4e23f3c 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchurl, lua5_3, openssl, zlib }:
+{ stdenv, pkgs, fetchurl, lua5_3, openssl, pcre, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "haproxy";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "ebb31550a5261091034f1b6ac7f4a8b9d79a8ce2a3ddcd7be5b5eb355c35ba65";
   };
 
-  buildInputs = [ lua5_3 openssl zlib ];
+  buildInputs = [ lua5_3 openssl pcre zlib ];
 
   # TODO: make it work on bsd as well
   makeFlags = [
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     "USE_LUA=yes"
     "LUA_LIB=${pkgs.lua5_3}/lib"
     "LUA_INC=${pkgs.lua5_3}/include"
+    "USE_PCRE=yes"
+    "USE_PCRE_JIT=yes"
     "USE_OPENSSL=yes"
     "USE_ZLIB=yes"
     (stdenv.lib.optionalString stdenv.isDarwin "CC=cc USE_KQUEUE=1")
