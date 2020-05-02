From: "Karsten Heymann" <karsten.heymann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sooperlooper: Add alsa library build dependency
Date: Sat, 02 May 2020 18:43:50 +0000
Message-ID: <86607.patch.f824c77cf20b@nixpkgs.nixlore.dev>
In-Reply-To: <86607@nixpkgs.nixlore.dev>
References: <86607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86607/commits/f824c77cf20bcd9d114b0d966d6874559073714b
X-GitHub-Login: kasimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, sooperlooper is built without alsa support:

    checking alsa/asoundlib.h usability... no
    checking alsa/asoundlib.h presence... no
    checking for alsa/asoundlib.h... no

This causes sooperlooper to have no midi ports, which prevents it from
being controlled by a hardware midi controller.

This change adds alsaLib as a build dependency. With this change the package
is build with support for alsa midi ports.

This is my very first nixpkgs pull request, if anything is suboptimal I will
happily fix it.
---
 pkgs/applications/audio/sooperlooper/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/sooperlooper/default.nix b/pkgs/applications/audio/sooperlooper/default.nix
index 3fb111db8517..24c5d16552a2 100644
--- a/pkgs/applications/audio/sooperlooper/default.nix
+++ b/pkgs/applications/audio/sooperlooper/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchFromGitHub, liblo, libxml2, libjack2, libsndfile, wxGTK, libsigcxx
 , libsamplerate, rubberband, pkgconfig, libtool, gettext, ncurses, which
 , autoreconfHook
+, alsaLib
 }:
 
 stdenv.mkDerivation rec {
   pname = "sooperlooper-git";
-  version = "2016-07-19";
+  version = "2016-07-19.1";
 
   src = fetchFromGitHub {
     owner = "essej";
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     liblo libxml2 libjack2 libsndfile wxGTK libsigcxx
     libsamplerate rubberband gettext ncurses
+    alsaLib
   ];
 
   meta = {
