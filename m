From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ffmpeg_4: drop
Date: Sat, 19 Dec 2026 20:56:50 +0000
Message-ID: <604795.patch.3d27e66126f3@nixpkgs.nixlore.dev>
In-Reply-To: <604795@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795/commits/3d27e66126f31f8dbe23e315b00262d32f5b5133
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/libraries/ffmpeg/default.nix | 12 ---------
 pkgs/development/libraries/ffmpeg/generic.nix | 27 ++-----------------
 pkgs/top-level/aliases.nix                    |  3 +++
 pkgs/top-level/all-packages.nix               |  3 ---
 4 files changed, 5 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index d6dcddd9b12e..e5e390cecaea 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -15,11 +15,6 @@ let
       // (initArgs // { inherit ffmpegVariant; })
     );
 
-  v4 = {
-    version = "4.4.9";
-    hash = "sha256-wFd4T7ZShEen6qC+ncGDMXtb62XJV+GlTxriT8Y/nmQ=";
-  };
-
   v6 = {
     version = "6.1.7";
     hash = "sha256-eo9lmCC5B1wB6WPC6gw15yIAePJSBb2ru5hsabja+FU=";
@@ -42,13 +37,6 @@ let
 in
 
 rec {
-  # We keep FFmpeg 4 around for now mainly for a couple of binary
-  # packages (Spotify and REAPER). Please don’t add new source packages
-  # that depend on this version.
-  ffmpeg_4 = mkFFmpeg v4 "small";
-  ffmpeg_4-headless = mkFFmpeg v4 "headless";
-  ffmpeg_4-full = mkFFmpeg v4 "full";
-
   ffmpeg_6 = mkFFmpeg v6 "small";
   ffmpeg_6-headless = mkFFmpeg v6 "headless";
   ffmpeg_6-full = mkFFmpeg v6 "full";
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index d2cfc1f20eae..643bed8cb093 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -219,9 +219,6 @@
   buildAvdevice ? withHeadlessDeps, # Build avdevice library
   buildAvfilter ? withHeadlessDeps, # Build avfilter library
   buildAvformat ? withHeadlessDeps, # Build avformat library
-  # Deprecated but depended upon by some packages.
-  # https://github.com/NixOS/nixpkgs/pull/211834#issuecomment-1417435991)
-  buildAvresample ? withHeadlessDeps && lib.versionOlder version "5", # Build avresample library
   buildAvutil ? withHeadlessDeps, # Build avutil library
   # Libpostproc is only available on versions lower than 8.0
   # https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/8c920c4c396163e3b9a0b428dd550d3c986236aa
@@ -421,13 +418,8 @@ assert withGPLv3 -> withGPL && withVersion3;
 assert withPixelutils -> buildAvutil;
 assert !(withMfx && withVpl); # incompatible features
 # Program dependencies
-assert
-  buildFfmpeg
-  -> buildAvcodec && buildAvfilter && buildAvformat && (buildSwresample || buildAvresample);
-assert
-  buildFfplay
-  ->
-    buildAvcodec && buildAvformat && buildSwscale && (buildSwresample || buildAvresample) && withSdl2;
+assert buildFfmpeg -> buildAvcodec && buildAvfilter && buildAvformat && buildSwresample;
+assert buildFfplay -> buildAvcodec && buildAvformat && buildSwscale && buildSwresample && withSdl2;
 assert buildFfprobe -> buildAvcodec && buildAvformat;
 # Library dependencies
 assert buildAvcodec -> buildAvutil; # configure flag since 0.6
@@ -465,13 +457,6 @@ stdenv.mkDerivation (
 
     patches =
       [ ]
-      ++ optionals (lib.versionOlder version "5") [
-        (fetchpatch2 {
-          name = "rename_iszero";
-          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/b27ae2c0b704e83f950980102bc3f12f9ec17cb0";
-          hash = "sha256-l1t4LcUDSW757diNu69NzvjenW5Mxb5aYtXz64Yl9gs=";
-        })
-      ]
       ++ optionals (lib.versionAtLeast version "5.1") [
         ./nvccflags-cpp14.patch
       ]
@@ -548,12 +533,6 @@ stdenv.mkDerivation (
       (enableFeature buildAvdevice "avdevice")
       (enableFeature buildAvfilter "avfilter")
       (enableFeature buildAvformat "avformat")
-    ]
-    ++ optionals (lib.versionOlder version "5") [
-      # Ffmpeg > 4 doesn't know about the flag anymore
-      (enableFeature buildAvresample "avresample")
-    ]
-    ++ [
       (enableFeature buildAvutil "avutil")
     ]
     ++ optionals (lib.versionOlder version "8.0") [
@@ -1024,7 +1003,6 @@ stdenv.mkDerivation (
           ++ optional buildAvdevice "libavdevice"
           ++ optional buildAvfilter "libavfilter"
           ++ optional buildAvformat "libavformat"
-          ++ optional buildAvresample "libavresample"
           ++ optional buildAvutil "libavutil"
           ++ optional buildPostproc "libpostproc"
           ++ optional buildSwresample "libswresample"
@@ -1101,7 +1079,6 @@ stdenv.mkDerivation (
         ++ optional buildAvdevice "libavdevice"
         ++ optional buildAvfilter "libavfilter"
         ++ optional buildAvformat "libavformat"
-        ++ optional buildAvresample "libavresample"
         ++ optional buildAvutil "libavutil"
         ++ optional buildPostproc "libpostproc"
         ++ optional buildSwresample "libswresample"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 48ba5173466a..56a5290945ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -932,6 +932,9 @@ mapAliases {
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   fetchmtn = throw "fetchmtn has been removed as it is not used in-tree and the only publicly-readable Monotone network server might be now Monotone's source code itself (which is a bootstrapping problem). Use local checkouts or locally vendor/adapt a copy from an older Nixpkgs checkout."; # Added 2026-08-22
   fflogs = throw "fflogs has been removed because it stopped working on 2026-06-29 and was replaced by archon-lite"; # Added 2026-07-03
+  ffmpeg_4 = throw "'ffmpeg_4' has been removed as it is outdated and unused in Nixpkgs, please use 'ffmpeg' instead, or 'ffmpeg_6' for compatibility"; # Added 2026-12-19
+  ffmpeg_4-full = throw "'ffmpeg_4-full' has been removed as it is outdated and unused in Nixpkgs, please use 'ffmpeg-full' instead, or 'ffmpeg_6-full' for compatibility"; # Added 2026-12-19
+  ffmpeg_4-headless = throw "'ffmpeg_4-headless' has been removed as it is outdated and unused in Nixpkgs, please use 'ffmpeg-headless' instead, or 'ffmpeg_6-headless' for compatibility"; # Added 2026-12-19
   FIL-plugins = throw "'FIL-plugins' has been renamed to/replaced by 'fil-plugins'"; # Converted to throw 2025-10-27
   finger_bsd = throw "'finger_bsd' has been renamed to/replaced by 'bsd-finger'"; # Converted to throw 2025-10-27
   fingerd_bsd = throw "'fingerd_bsd' has been renamed to/replaced by 'bsd-fingerd'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 632c08fdc64e..d15094df4c98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5002,9 +5002,6 @@ with pkgs;
   factor-lang = factor-lang-0_102;
 
   inherit (callPackage ../development/libraries/ffmpeg { })
-    ffmpeg_4
-    ffmpeg_4-headless
-    ffmpeg_4-full
     ffmpeg_6
     ffmpeg_6-headless
     ffmpeg_6-full
