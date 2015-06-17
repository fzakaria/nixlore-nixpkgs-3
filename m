From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wxmac: fixed impure libiconv
Date: Wed, 17 Jun 2015 13:56:00 +0000
Message-ID: <8367.patch.6513479402c9@nixpkgs.nixlore.dev>
In-Reply-To: <8367@nixpkgs.nixlore.dev>
References: <8367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8367/commits/6513479402c946cd34f81a1e2659b61da294d7c8
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxmac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wxmac/default.nix b/pkgs/development/libraries/wxmac/default.nix
index 1437f8c807e5..9734fd358ea2 100644
--- a/pkgs/development/libraries/wxmac/default.nix
+++ b/pkgs/development/libraries/wxmac/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, setfile, rez, derez,
-  expat, libjpeg, libpng, libtiff, zlib
+  expat, libiconv, libjpeg, libpng, libtiff, zlib
 }:
 
 with stdenv.lib;
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./wx.patch ];
 
-  buildInputs = [ setfile rez derez expat libjpeg libpng libtiff zlib ];
+  buildInputs = [ setfile rez derez expat libiconv libjpeg libpng libtiff zlib ];
 
   configureFlags = [
     "--enable-unicode"
