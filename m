From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newt: add tcl dependency
Date: Tue, 23 Feb 2016 22:00:23 +0000
Message-ID: <13399.patch.896a5e4b465e@nixpkgs.nixlore.dev>
In-Reply-To: <13399@nixpkgs.nixlore.dev>
References: <13399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13399/commits/896a5e4b465e76216b708bf714ea240887255200
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/newt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
index f5f72c006c73..2704cb57e1a2 100644
--- a/pkgs/development/libraries/newt/default.nix
+++ b/pkgs/development/libraries/newt/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, slang, popt }:
+{ fetchurl, stdenv, slang, popt, tcl }:
 
 stdenv.mkDerivation rec {
   name = "newt-0.52.15";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sed -i -e s,/usr/bin/install,install, -e s,-I/usr/include/slang,, Makefile.in po/Makefile
   '';
 
-  buildInputs = [ slang popt ];
+  buildInputs = [ slang popt tcl ];
 
   crossAttrs = {
     makeFlags = "CROSS_COMPILE=${stdenv.cross.config}-";
