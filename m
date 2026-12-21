From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] ardour_8: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:24:13 +0000
Message-ID: <605491.patch.cb12f0edb271@nixpkgs.nixlore.dev>
In-Reply-To: <605491@nixpkgs.nixlore.dev>
References: <605491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605491/commits/cb12f0edb271e435623366e6d675ba5b422d3668
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ar/ardour_8/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ar/ardour_8/package.nix b/pkgs/by-name/ar/ardour_8/package.nix
index b98bb8f97358..e73e45ceb523 100644
--- a/pkgs/by-name/ar/ardour_8/package.nix
+++ b/pkgs/by-name/ar/ardour_8/package.nix
@@ -5,6 +5,7 @@
   fetchzip,
   alsa-lib,
   aubio,
+  bashNonInteractive,
   boost,
   cairomm_1_0,
   cppunit,
@@ -16,6 +17,7 @@
   fftwSinglePrec,
   flac,
   fluidsynth,
+  gettext,
   glibc,
   glibmm_2_4,
   graphviz,
@@ -105,8 +107,11 @@ stdenv.mkDerivation (
         --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
     '';
 
+    strictDeps = true;
+    __structuredAttrs = true;
     nativeBuildInputs = [
       doxygen
+      gettext # msgfmt
       graphviz # for dot
       itstool
       makeWrapper
@@ -119,6 +124,7 @@ stdenv.mkDerivation (
     buildInputs = [
       alsa-lib
       aubio
+      bashNonInteractive # Shebangs of ardour8-lua and lib/ardour8 scripts
       boost
       cairomm_1_0
       cppunit
