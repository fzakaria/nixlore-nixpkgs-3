From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Add non suite
Date: Sat, 10 Oct 2015 16:01:59 +0000
Message-ID: <10305.patch.25fde59c1465@nixpkgs.nixlore.dev>
In-Reply-To: <10305@nixpkgs.nixlore.dev>
References: <10305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10305/commits/25fde59c14650938dc97775b551d9b6ef2885377
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/non/default.nix | 17 +++++++++--------
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
index 87a979f667f5..a2fb69c278b3 100644
--- a/pkgs/applications/audio/non/default.nix
+++ b/pkgs/applications/audio/non/default.nix
@@ -1,24 +1,25 @@
-{ stdenv, fetchgit, cairo, libjpeg, libXft, pkgconfig, python2, ntk, libsndfile, libjack2, libsigcxx, liblo, liblrdf, ladspaH}:
+{ stdenv, pkgs, fetchgit}:
 
 stdenv.mkDerivation rec {
-  name = "non-DAW";
-  version = "2015-10-28";
+  name = "non";
+  version = "2015-10-6";
   src = fetchgit {
-    url = "git://github.com/original-make/non.git";
-    sha256 = "13ciagbzm67izb0siyb5xw6n8bla9kkyarqbp9mjzsh87kamv4b8";
+    url = "git://github.com/original-male/non.git";
+    rev = "88fe7e7b97c97b8733506685f043cbc71b196646";
+    sha256 = "1v5lks2m27837p84x9ffrl6rgdgx1my29n2cq27ifd13w9y8694s";
   };
 
-    buildInputs = [ stdenv pkgconfig  python2 cairo libjpeg ntk libjack2  libsndfile ladspaH liblrdf liblo libsigcxx];
+    buildInputs = [ pkgs.pkgconfig pkgs.python2 pkgs.cairo pkgs.libjpeg pkgs.ntk pkgs.libjack2 pkgs.libsndfile pkgs.ladspaH pkgs.liblrdf pkgs.liblo pkgs.libsigcxx ];
     configurePhase = ''python waf configure --prefix=$out'';
     buildPhase = ''python waf build'';
     installPhase = ''python waf install'';
 
   meta = {
-    description = "Lightweight and lightning fast Digital Audio Workstation";
+    description = "Lightweight and lightning fast modular Digital Audio
+Workstation";
     version = "${version}";
     homepage = "http://non.tuxfamily.org/";
     license = stdenv.lib.licenses.lgpl21;
     platforms = stdenv.lib.platforms.linux;
   };
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea926a80dac4..ca93d7d46553 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7694,6 +7694,7 @@ let
     nix = pkgs.nixUnstable;
   };
 
+  non = callPackage ../applications/audio/non { };
   nspr = callPackage ../development/libraries/nspr { };
 
   nss = lowPrio (callPackage ../development/libraries/nss { });
