From: "Joseph Abrahamson" <me@jspha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Eliminate "libtool" buildInput for Crypto++
Date: Wed, 04 Feb 2015 21:24:38 +0000
Message-ID: <6157.patch.cc41025e102c@nixpkgs.nixlore.dev>
In-Reply-To: <6157@nixpkgs.nixlore.dev>
References: <6157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6157/commits/cc41025e102c9028149a998f5f4c022a79f1fb29
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the libtool derivation pulled in previously is
invalid. It lacks the `-static` flag that Crypto++ uses.
---
 pkgs/development/libraries/crypto++/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
index c326fb7fd384..0952c070b007 100644
--- a/pkgs/development/libraries/crypto++/default.nix
+++ b/pkgs/development/libraries/crypto++/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, unzip, libtool }:
+{ fetchurl, stdenv, unzip }:
 
 stdenv.mkDerivation rec {
   name = "crypto++-5.6.2";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   patches = stdenv.lib.optional (stdenv.system != "i686-cygwin") ./dll.patch;
 
-  buildInputs = [ unzip libtool ];
+  buildInputs = [ unzip ];
 
   # Unpack the thing in a subdirectory.
   unpackPhase = ''
