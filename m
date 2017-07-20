From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flac123: use autoreconfHook
Date: Thu, 20 Jul 2017 13:50:46 +0000
Message-ID: <27520.patch.ce20687f1003@nixpkgs.nixlore.dev>
In-Reply-To: <27520@nixpkgs.nixlore.dev>
References: <27520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27520/commits/ce20687f1003a11f95fc63d5d4646f11bbed6868
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flac123/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/flac123/default.nix b/pkgs/applications/audio/flac123/default.nix
index 0f6ad443de20..f0863bfc50b0 100644
--- a/pkgs/applications/audio/flac123/default.nix
+++ b/pkgs/applications/audio/flac123/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoconf, automake, flac, libao, libogg, popt }:
+{ stdenv, fetchurl, autoreconfHook, flac, libao, libogg, popt }:
 
 stdenv.mkDerivation rec {
   name = "flac123-${version}";
@@ -9,13 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "0zg4ahkg7v81za518x32wldf42g0rrvlrcqhrg9sv3li9bayyxhr";
   };
 
-  preConfigure = ''
-    aclocal
-    autoconf
-    automake -a
-  '';
-
-  buildInputs = [ autoconf automake flac libao libogg popt ];
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ flac libao libogg popt ];
 
   meta = with stdenv.lib; {
     homepage = http://flac-tools.sourceforge.net/;
