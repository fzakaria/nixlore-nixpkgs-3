From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "spidermonkey_60: 60.4.0 -> 60.7.0"
Date: Wed, 05 Jun 2019 13:06:54 +0000
Message-ID: <62729.patch.b59ea7f8dc92@nixpkgs.nixlore.dev>
In-Reply-To: <62729@nixpkgs.nixlore.dev>
References: <62729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62729/commits/b59ea7f8dc92a95e7a3061583f97e08504b278ae
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 081408041a3b0dad520e1d1fc501faecbfa04996.
---
 pkgs/development/interpreters/spidermonkey/60.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/60.nix b/pkgs/development/interpreters/spidermonkey/60.nix
index 096452d2ce4f..1dfaf9a22860 100644
--- a/pkgs/development/interpreters/spidermonkey/60.nix
+++ b/pkgs/development/interpreters/spidermonkey/60.nix
@@ -1,13 +1,14 @@
 { stdenv, fetchurl, fetchpatch, autoconf213, pkgconfig, perl, python2, zip
 , which, readline, zlib, icu }:
 
-stdenv.mkDerivation rec {
-  pname = "spidermonkey";
-  version = "60.7.0";
+let
+  version = "60.4.0";
+in stdenv.mkDerivation rec {
+  name = "spidermonkey-${version}";
 
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}esr/source/firefox-${version}esr.source.tar.xz";
-    sha256 = "08x0nijh0ja5jza95a8y030ibk756bn7zlw3a3c4750yilfhqpqa";
+    sha256 = "11gzxd82grc3kg1ha4yni6ag6b97n46qycvv6x15s91ziia5hli0";
   };
 
   buildInputs = [ readline zlib icu ];
