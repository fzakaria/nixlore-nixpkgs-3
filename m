From: "Thomas Bach" <t.bach@ilexius.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haproxy: enable LUA support
Date: Tue, 14 Mar 2017 21:38:24 +0000
Message-ID: <23901.patch.0c60e27ae0c2@nixpkgs.nixlore.dev>
In-Reply-To: <23901@nixpkgs.nixlore.dev>
References: <23901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23901/commits/0c60e27ae0c26f5f7a5de95d51dc1b93d98b8cfc
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #23806.
---
 pkgs/tools/networking/haproxy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index 1e4ccabb2e2e..e4e68c593323 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchurl, openssl, zlib }:
+{ stdenv, pkgs, fetchurl, lua5_3, openssl, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "haproxy";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "ebb31550a5261091034f1b6ac7f4a8b9d79a8ce2a3ddcd7be5b5eb355c35ba65";
   };
 
-  buildInputs = [ openssl zlib ];
+  buildInputs = [ lua5_3 openssl zlib ];
 
   # TODO: make it work on bsd as well
   makeFlags = [
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
     "TARGET=${if stdenv.isSunOS then "solaris" else if stdenv.isLinux then "linux2628" else "generic"}"
   ];
   buildFlags = [
+    "USE_LUA=yes"
+    "LUA_LIB=${pkgs.lua5_3}/lib"
+    "LUA_INC=${pkgs.lua5_3}/include"
     "USE_OPENSSL=yes"
     "USE_ZLIB=yes"
     (stdenv.lib.optionalString stdenv.isDarwin "CC=cc USE_KQUEUE=1")
