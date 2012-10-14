From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] - minimize the number of places the version is specified..
Date: Sun, 14 Oct 2012 06:54:38 +0000
Message-ID: <152.patch.bd0be149abe6@nixpkgs.nixlore.dev>
In-Reply-To: <152@nixpkgs.nixlore.dev>
References: <152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152/commits/bd0be149abe6e957eac16718ced1bdaa7f426d01
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flactag/default.nix           | 5 +++--
 pkgs/development/libraries/libmusicbrainz/default.nix | 4 ++--
 pkgs/development/libraries/unac/default.nix           | 2 +-
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/flactag/default.nix b/pkgs/applications/audio/flactag/default.nix
index c37bdbcdecba..fa61676eb0e6 100644
--- a/pkgs/applications/audio/flactag/default.nix
+++ b/pkgs/applications/audio/flactag/default.nix
@@ -1,10 +1,11 @@
 {stdenv, fetchurl, libmusicbrainz, flac, slang, neon, unac, libjpeg, asciidoc, libdiscid, pkgconfig}:
 
 stdenv.mkDerivation rec {
-  name = "flactag-2.0.4";
+  ver = "2.0.4";
+  name = "flactag-${ver}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/flactag/v2.0.4/flactag-2.0.4.tar.gz";
+    url = "mirror://sourceforge/flactag/v$ver}/${name}.tar.gz";
     sha256 = "c96718ac3ed3a0af494a1970ff64a606bfa54ac78854c5d1c7c19586177335b2";
   };
 
diff --git a/pkgs/development/libraries/libmusicbrainz/default.nix b/pkgs/development/libraries/libmusicbrainz/default.nix
index c078818a0a65..6bb2c01dcff4 100644
--- a/pkgs/development/libraries/libmusicbrainz/default.nix
+++ b/pkgs/development/libraries/libmusicbrainz/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   dontUseCmakeBuildDir=true;
 
   src = fetchurl {
-    url = https://github.com/downloads/metabrainz/libmusicbrainz/libmusicbrainz-5.0.1.tar.gz;
+    url = "https://github.com/downloads/metabrainz/libmusicbrainz/${name}.tar.gz";
     sha256 = "1ca75e1c5059a3620b0d82633b1f468acc2a65fcc4305f844ec44f6fb5db82d5";
   };
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
       The libmusicbrainz (also known as mb_client or MusicBrainz Client
       Library) is a development library geared towards developers who wish to
       add MusicBrainz lookup capabilities to their applications.'';
-    maintainers = [ stdenv.lib.maintainers.urkud ];
+    maintainers = [ stdenv.lib.maintainers.urkud stdenv.lib.maintainers.jcumming ];
     platforms = stdenv.lib.platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/unac/default.nix b/pkgs/development/libraries/unac/default.nix
index 3e1359d7e8bf..18ba1764ed33 100644
--- a/pkgs/development/libraries/unac/default.nix
+++ b/pkgs/development/libraries/unac/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "unac-1.7.0";
 
   src = fetchurl {
-    url = http://download.savannah.gnu.org/releases/unac/unac-1.7.0.tar.gz;
+    url = "http://download.savannah.gnu.org/releases/unac/${name}.tar.gz";
     sha256 = "1r54dzgcgrmllps1wzivzwx1dzjxcs7v2swwf7jrlp125154k0jy";
   };
 
