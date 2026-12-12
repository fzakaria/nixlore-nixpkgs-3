From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] gst_all_1.gst-plugins-bad: remove unused gnutls dependency
Date: Sat, 12 Dec 2026 15:19:13 +0000
Message-ID: <601400.patch.edc7743494ef@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/edc7743494ef016c2318ee6f89331160d1020536
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151913.rrkUy6w3bmKuQN_J6FPrnUVzCgeAyhtrMsoaPLsfiHM@z>

In the gstreamer source code, the only mention of `gnutls` in -bad is
`libcurl3-gnutls-dev` in a README, nothing in source. `gnutls` does have
corresponding source in -good, but that does not have an effect while
openssl is in use. Thus, gnutls seems unused here.
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 4fe7af0725e5..84d935edb697 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   replaceVars,
   meson,
   ninja,
@@ -85,7 +84,6 @@
   libva,
   wayland,
   libwebp,
-  gnutls,
   mjpegtools,
   libGL,
   addDriverRunpath,
@@ -192,7 +190,6 @@ stdenv.mkDerivation (finalAttrs: {
     srtp
     fluidsynth
     libwebp
-    gnutls
     game-music-emu
     openssl
     libxml2
