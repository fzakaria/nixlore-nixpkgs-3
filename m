From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] chromium: Fix build for versions older than 21.x.
Date: Wed, 04 Jul 2012 14:21:28 +0000
Message-ID: <36.patch.834d8be46e04@nixpkgs.nixlore.dev>
In-Reply-To: <36@nixpkgs.nixlore.dev>
References: <36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36/commits/834d8be46e0469d80bd9e208793991694d4d6ec2
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current stable version won't build if gyp can't use svnversion from the
subversion package, so let's provide it for versions below 21.x.
---
 pkgs/applications/networking/browsers/chromium/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 751aaf8ee67d..4c3a02dcecc2 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -1,5 +1,8 @@
 { stdenv, getConfig, fetchurl, makeWrapper, which
 
+# this is needed in order to build the versions older than 21.x
+, subversion
+
 # default dependencies
 , bzip2, flac, speex
 , libevent, expat, libjpeg
@@ -70,12 +73,14 @@ let
     use_system_v8 = false;
   };
 
+  needsSubversion = stdenv.lib.versionOlder sourceInfo.version "21.0.0.0";
+
   defaultDependencies = [
     bzip2 flac speex
     libevent expat libjpeg
     libpng libxml2 libxslt
     xdg_utils yasm zlib
-  ];
+  ] ++ stdenv.lib.optional needsSubversion subversion;
 
 in stdenv.mkDerivation rec {
   name = "${packageName}-${version}";
