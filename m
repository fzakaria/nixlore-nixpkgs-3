From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Adding MuseScore: music composition & notation software
Date: Fri, 08 Jun 2012 16:45:28 +0000
Message-ID: <9.patch.dceddbe2a138@nixpkgs.nixlore.dev>
In-Reply-To: <9@nixpkgs.nixlore.dev>
References: <9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9/commits/dceddbe2a13875c883c1b9f7c4d2a8ef35942386
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 13 ++++++-------
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index d12c868c6971..a206c9ac4aca 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchurl, alsaLib, cmake, freetype, jackaudio, libsndfile, pkgconfig, qt4 }:
+
 stdenv.mkDerivation rec {
   version = "1.2";
   name = "musescore-${version}";
@@ -18,16 +19,14 @@ stdenv.mkDerivation rec {
     cd mscore
     sed -e "s@/usr/include/freetype2@${freetype}/include/freetype2@" \
       -i mscore/CMakeLists.txt
-    
   '';
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RELEASE" ];
-
   buildPhase = "make -f Makefile";
-
-  # installPhase = ''
-  #   make package
-  # '';
+  
+  installPhase = ''
+    mkdir -p $out/bin
+    cp mscore/mscore $out/bin
+  '';
 
   meta = with stdenv.lib; {
     description = "Music composition & notation software";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6b441be5236..4887eca825a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7174,6 +7174,8 @@ let
     jackSupport = getConfig [ "mumble" "jackSupport" ] false;
   };
 
+  musescore = callPackage ../applications/audio/musescore { };
+
   mutt = callPackage ../applications/networking/mailreaders/mutt { };
 
   msmtp = callPackage ../applications/networking/msmtp { };
