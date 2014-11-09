From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncmpcpp: 0.5.10 -> 0.6.1
Date: Sun, 09 Nov 2014 12:04:12 +0000
Message-ID: <4909.patch.28fbf33554f0@nixpkgs.nixlore.dev>
In-Reply-To: <4909@nixpkgs.nixlore.dev>
References: <4909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4909/commits/28fbf33554f0c67c5b6c4ea5ef66fff3d16df9ba
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncmpcpp/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
index 186c52654337..6e4ddcb1e9cb 100644
--- a/pkgs/applications/audio/ncmpcpp/default.nix
+++ b/pkgs/applications/audio/ncmpcpp/default.nix
@@ -1,16 +1,18 @@
 { stdenv, fetchurl, ncurses, curl, taglib, fftw, mpd_clientlib, pkgconfig
-, libiconvOrEmpty }:
+, libiconvOrEmpty, boost, readline }:
 
 stdenv.mkDerivation rec {
-  version = "0.5.10";
+  version = "0.6.1";
   name = "ncmpcpp-${version}";
 
   src = fetchurl {
     url = "http://ncmpcpp.rybczak.net/stable/ncmpcpp-${version}.tar.bz2";
-    sha256 = "ff6d5376a2d9caba6f5bb78e68af77cefbdb2f04cd256f738e39f8ac9a79a4a8";
+    sha256 = "033a18hj0q0smm5n0ykld9az7w95myr7jm2b1bjm0h2q5927x8qm";
   };
 
-  buildInputs = [ ncurses curl taglib fftw mpd_clientlib pkgconfig ]
+  configureFlags = "BOOST_LIB_SUFFIX=";
+
+  buildInputs = [ ncurses curl taglib fftw mpd_clientlib boost pkgconfig readline ]
     ++ libiconvOrEmpty;
 
   meta = with stdenv.lib; {
@@ -21,4 +23,3 @@ stdenv.mkDerivation rec {
     platforms   = platforms.all;
   };
 }
-
