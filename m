From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] handbrake: 1.11.2 -> 1.12.0
Date: Mon, 28 Dec 2026 14:59:57 +0000
Message-ID: <608525.patch.3c43a6e5afe7@nixpkgs.nixlore.dev>
In-Reply-To: <608525@nixpkgs.nixlore.dev>
References: <608525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608525/commits/3c43a6e5afe7b122bae40edde7767c5ff7b3ba31
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow upstream to ffmpeg 9.1, x265 4.4 and SVT-AV1 4.3.1, and add the
new libudfread dependency. The NVENC code now needs AV1 definitions, so
use nv-codec-headers-12, as ffmpeg does.

https://github.com/HandBrake/HandBrake/releases/tag/1.12.0

Assisted-by: Claude Code 2.1.358 (claude-opus-5-6)
---
 pkgs/by-name/ha/handbrake/package.nix | 90 +++++++++++----------------
 1 file changed, 35 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 442338ae80cf..3b18b2eafeb5 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -10,10 +10,7 @@
 {
   stdenv,
   lib,
-  applyPatches,
   fetchFromGitHub,
-  fetchFromGitLab,
-  fetchpatch2,
   # For tests
   testers,
   runCommand,
@@ -29,8 +26,8 @@
   numactl,
   writeText,
   # Processing, video codecs, containers
-  ffmpeg_8-full,
-  nv-codec-headers,
+  ffmpeg_9-full,
+  nv-codec-headers-12,
   libogg,
   x264,
   x265,
@@ -61,6 +58,7 @@
   libdvdnav,
   libdvdcss,
   libbluray,
+  libudfread,
   # GTK
   # NOTE: 2019-07-19: The gtk3 package has a transitive dependency on dbus,
   # which in turn depends on systemd. systemd is not supported on Darwin, so
@@ -93,38 +91,14 @@
 }:
 
 let
-  version = "1.11.2";
+  version = "1.12.0";
 
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "HandBrake";
-      repo = "HandBrake";
-      # uses version commit for logic in version.txt
-      rev = "9eb6c936803e8b071035b1a77662cb0db58441ea";
-      hash = "sha256-f4kBFeW1yVFLlXGAimWsZx+9PKlgR6xrXUZG+CBh28A=";
-    };
-
-    patches = [
-      # Update x265 submodule to v4.2, drop in next release
-      (fetchpatch2 {
-        url = "https://github.com/HandBrake/HandBrake/commit/432514bf839e7280511e4a7afc35fb4868ef4d0b.patch";
-        excludes = [
-          "contrib/x265/module.defs"
-          "contrib/x265_8bit/module.defs"
-          "contrib/x265_10bit/module.defs"
-          "contrib/x265_12bit/module.defs"
-        ];
-        hash = "sha256-xwIY1pO9mKbrQFjQCENuvntIoiZTHeUVg8axrl3zxxo=";
-      })
-      # Update ffmpeg to v8.1.2, drop if backported
-      (fetchpatch2 {
-        url = "https://github.com/HandBrake/HandBrake/commit/02b704c5cf2e73d227fbb5be151501b232b0e5f2.patch?full_index=1";
-        excludes = [
-          "contrib/ffmpeg/module.defs"
-        ];
-        hash = "sha256-fSfLXH+aRwVv9BrDT1oNBHD2VUbAnN3jVu3CJeoaAKg=";
-      })
-    ];
+  src = fetchFromGitHub {
+    owner = "HandBrake";
+    repo = "HandBrake";
+    # uses version commit for logic in version.txt
+    rev = "d565485a636f021ae0807b0fa9ad765feac35bd3";
+    hash = "sha256-ze0vYDqnyNk+rrN6GaycY9SL8LUJcAI+YWLcked7GPs=";
   };
 
   # Handbrake maintains a set of ffmpeg patches. In particular, these
@@ -132,7 +106,7 @@ let
   # https://github.com/HandBrake/HandBrake/issues/4029
   # base ffmpeg version is specified in:
   # https://github.com/HandBrake/HandBrake/blob/master/contrib/ffmpeg/module.defs
-  ffmpeg-hb = ffmpeg_8-full.overrideAttrs (old: {
+  ffmpeg-hb = ffmpeg_9-full.overrideAttrs (old: {
     patches = (old.patches or [ ]) ++ [
       "${src}/contrib/ffmpeg/A01-mov-read-name-track-tag-written-by-movenc.patch"
       "${src}/contrib/ffmpeg/A02-movenc-write-3gpp-track-titl-tag.patch"
@@ -140,7 +114,7 @@ let
       "${src}/contrib/ffmpeg/A04-movenc-write-3gpp-track-names-tags-for-all-available.patch"
       "${src}/contrib/ffmpeg/A05-avformat-mov-add-support-audio-fallback-track-ref.patch"
       "${src}/contrib/ffmpeg/A06-avformat-mov-read-and-write-additional-iTunes-style-.patch"
-      "${src}/contrib/ffmpeg/A07-avformat-movenc-write-iTunEXTC-and-iTunMOVI-metadata.patch"
+      "${src}/contrib/ffmpeg/A07-movenc-set-the-chapters-track-language-to-the-same-a.patch"
       "${src}/contrib/ffmpeg/A08-dvdsubdec-fix-processing-of-partial-packets.patch"
       "${src}/contrib/ffmpeg/A09-dvdsubdec-return-number-of-bytes-used.patch"
       "${src}/contrib/ffmpeg/A10-dvdsubdec-use-pts-of-initial-packet.patch"
@@ -148,25 +122,30 @@ let
       "${src}/contrib/ffmpeg/A12-ccaption_dec-fix-pts-in-real_time-mode.patch"
       "${src}/contrib/ffmpeg/A13-avformat-matroskaenc-return-error-if-aac-extradata-c.patch"
       "${src}/contrib/ffmpeg/A14-Expose-the-unmodified-Dolby-Vision-RPU-T35-buffers.patch"
-      "${src}/contrib/ffmpeg/A16-libavcodec-qsvenc.c-update-has_b_frames-value-after-.patch"
-      "${src}/contrib/ffmpeg/A17-qsv-enable-av1-scc.patch"
-      "${src}/contrib/ffmpeg/A18-fixed-BT2020-BT709-conversion-via-VPP.patch"
-      "${src}/contrib/ffmpeg/A19-videotoolbox-disable-H.264-10-bit-on-Intel-macOS-it-.patch"
-      "${src}/contrib/ffmpeg/A20-videotoolbox-speedup-decoding.patch"
-      "${src}/contrib/ffmpeg/A21-Revert-avcodec-amfenc-GPU-driver-version-check.patch"
-      "${src}/contrib/ffmpeg/A22-fix-d3d11-static-pool-size-error.patch"
-      "${src}/contrib/ffmpeg/A23-movenc-set-the-chapters-track-language-to-the-same-a.patch"
-      "${src}/contrib/ffmpeg/A24-movenc-use-version-2-audio-descriptor-for-2-channels.patch"
+      "${src}/contrib/ffmpeg/A15-libavcodec-qsvenc.c-update-has_b_frames-value-after-.patch"
+      "${src}/contrib/ffmpeg/A16-qsv-enable-av1-scc.patch"
+      "${src}/contrib/ffmpeg/A17-fixed-BT2020-BT709-conversion-via-VPP.patch"
+      "${src}/contrib/ffmpeg/A18-videotoolbox-disable-H.264-10-bit-on-Intel-macOS-it-.patch"
+      "${src}/contrib/ffmpeg/A19-videotoolbox-speedup-decoding.patch"
+      "${src}/contrib/ffmpeg/A20-Revert-avcodec-amfenc-GPU-driver-version-check.patch"
+      "${src}/contrib/ffmpeg/A21-fix-d3d11-static-pool-size-error.patch"
+      "${src}/contrib/ffmpeg/A22-avcodec-amfdec-Reinitilize-hw_frames_ctx-on-resoluti.patch"
+      "${src}/contrib/ffmpeg/A23-derive-dv-average-frame-rate.patch"
+      "${src}/contrib/ffmpeg/A24-pgssubdec-additions.patch"
+      "${src}/contrib/ffmpeg/A25-avcodec-amfdec-check-decoder-capabilities-before-ini.patch"
+      "${src}/contrib/ffmpeg/A26-avutil-hwcontext_amf-fix-transfer-format-selection.patch"
     ];
   });
 
   x265-hb = x265.overrideAttrs (old: {
-    version = "4.2";
-    sourceRoot = "x265_4.2/source";
+    version = "4.4";
+    sourceRoot = "x265_4.4/source";
     src = fetchurl {
-      url = "https://bitbucket.org/multicoreware/x265_git/downloads/x265_4.2.tar.gz";
-      hash = "sha256-QLHqBFPgMJ8OupNODd9TP49ilZZmeeiJTo8cHI1eEhA=";
+      url = "https://github.com/Multicorewareinc/x265/releases/download/4.4/x265_4.4.tar.gz";
+      hash = "sha256-szsYE1GwBJlMwCqStNJPOJwtZmyvXtuKlqQ0IuCYmu4=";
     };
+    # nixpkgs' patches for x265 4.3 are obsolete in 4.4
+    patches = [ ];
     # nixpkgs' x265 sourceRoot is x265-.../source whereas handbrake's x265 patches
     # are written with respect to the parent directory instead of that source directory.
     # patches which don't cleanly apply are commented out.
@@ -180,12 +159,12 @@ let
   });
 
   svt-av1-hb = svt-av1.overrideAttrs (old: rec {
-    version = "4.1.0";
-    src = fetchFromGitLab {
+    version = "4.3.1";
+    src = fetchFromGitHub {
       owner = "AOMediaCodec";
       repo = "SVT-AV1";
       tag = "v${version}";
-      hash = "sha256-NPJG1SsRlG9kGtUwdJa/uP6DAtF09nCctzeorrvjAhQ=";
+      hash = "sha256-3Z23LtZNgyimaYGgXQVDrNVNPNSWgZ8fWEsBZuoCSgs=";
     };
     postPatch = (old.postPatch or "") + ''
       pushd ..
@@ -292,6 +271,7 @@ let
       libopus
       libsamplerate
       libtheora
+      libudfread
       libvorbis
       libvpx
       libxml2
@@ -326,7 +306,7 @@ let
     ++ optional useFdk fdk_aac
     # NOTE: 2018-12-27: Handbrake supports nv-codec-headers for Linux only,
     # look at ./make/configure.py search "enable_nvenc"
-    ++ optional stdenv.hostPlatform.isLinux nv-codec-headers;
+    ++ optional stdenv.hostPlatform.isLinux nv-codec-headers-12;
 
     configureFlags = [
       "--disable-df-fetch"
