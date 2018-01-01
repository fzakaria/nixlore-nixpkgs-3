From: "ft" <ft@zeus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supercollider: added alsaLib as dependency, req. for MIDI on Linux
Date: Mon, 01 Jan 2018 03:49:09 +0000
Message-ID: <33262.patch.9de04fb800f3@nixpkgs.nixlore.dev>
In-Reply-To: <33262@nixpkgs.nixlore.dev>
References: <33262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33262/commits/9de04fb800f3a678f3711cfbe63310a4d06a737c
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 642fd928f41d..e294888ead73 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, cmake, pkgconfig
 , libjack2, libsndfile, fftw, curl, gcc
 , libXt, qtbase, qttools, qtwebkit, readline
+, withAlsa ? !stdenv.isDarwin, alsaLib             # ALSA is required for MIDI to work in SC
+, withAvahi ? false, avahi                         # Avahai is optional dependency
 , useSCEL ? false, emacs
 }:
 
@@ -24,10 +26,12 @@ stdenv.mkDerivation rec {
     -DSC_EL=${if useSCEL then "ON" else "OFF"}
   '';
 
-  nativeBuildInputs = [ cmake pkgconfig qttools ];
+  nativeBuildInputs = [cmake pkgconfig qttools ]
+    ++ optional withAlsa alsaLib;
 
   buildInputs = [
     gcc libjack2 libsndfile fftw curl libXt qtbase qtwebkit readline ]
+      ++ optional withAvahi avahi
       ++ optional useSCEL emacs;
 
   meta = {
