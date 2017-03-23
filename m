From: "Thomas Bach" <t.bach@ilexius.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haproxy: adding configurable options for PCRE and LUA support
Date: Thu, 23 Mar 2017 20:34:29 +0000
Message-ID: <24248.patch.34f3db275674@nixpkgs.nixlore.dev>
In-Reply-To: <24248@nixpkgs.nixlore.dev>
References: <24248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24248/commits/34f3db2756741c8a563bcc63702a88aa11866aad
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCRE is enabled by default as it brings. LUA support does not compile on
Darwin (see #23901). Hence, it is disabled on this platform by default.
---
 pkgs/tools/networking/haproxy/default.nix | 17 +++++++++++++++--
 pkgs/top-level/all-packages.nix           |  7 ++++++-
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index 88c750525b26..bdb028da197b 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, pkgs, fetchurl, openssl, zlib }:
+{ useLua ? false
+, usePcre ? false
+, stdenv, fetchurl
+, openssl, zlib, lua ? null, pcre ? null
+}:
 
 stdenv.mkDerivation rec {
   pname = "haproxy";
@@ -12,7 +16,9 @@ stdenv.mkDerivation rec {
     sha256 = "ebb31550a5261091034f1b6ac7f4a8b9d79a8ce2a3ddcd7be5b5eb355c35ba65";
   };
 
-  buildInputs = [ openssl zlib ];
+  buildInputs = [ openssl zlib ]
+    ++ stdenv.lib.optional useLua lua
+    ++ stdenv.lib.optional usePcre pcre;
 
   # TODO: make it work on bsd as well
   makeFlags = [
@@ -25,6 +31,13 @@ stdenv.mkDerivation rec {
   buildFlags = [
     "USE_OPENSSL=yes"
     "USE_ZLIB=yes"
+  ] ++ stdenv.lib.optionals usePcre [
+    "USE_PCRE=yes"
+    "USE_PCRE_JIT=yes"
+  ] ++ stdenv.lib.optionals useLua [
+    "USE_LUA=yes"
+    "LUA_LIB=${lua}/lib"
+    "LUA_INC=${lua}/include"
   ] ++ stdenv.lib.optional stdenv.isDarwin "CC=cc";
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 165761611132..9bbba3800ae8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2212,7 +2212,12 @@ with pkgs;
 
   h2 = callPackage ../servers/h2 { };
 
-  haproxy = callPackage ../tools/networking/haproxy { };
+  haproxy = callPackage ../tools/networking/haproxy {
+    useLua = if stdenv.isDarwin then false else true;
+    lua = if stdenv.isDarwin then null else lua5_3;
+    usePcre = true;
+    pcre = pcre;
+  };
 
   haveged = callPackage ../tools/security/haveged { };
 
