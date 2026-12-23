From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openur-ffmpeg: 9.0.2.508 -> 9.1.0.534
Date: Wed, 23 Dec 2026 06:41:26 +0000
Message-ID: <606295.patch.416dd53ff3f7@nixpkgs.nixlore.dev>
In-Reply-To: <606295@nixpkgs.nixlore.dev>
References: <606295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606295/commits/416dd53ff3f7afa55201f6648b608e1043f39d0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ebab2b8cdff77fd08472a4c0ab967faed355813)
---
 pkgs/by-name/op/openur-ffmpeg/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openur-ffmpeg/package.nix b/pkgs/by-name/op/openur-ffmpeg/package.nix
index 85e33339de5a..52594e3d1360 100644
--- a/pkgs/by-name/op/openur-ffmpeg/package.nix
+++ b/pkgs/by-name/op/openur-ffmpeg/package.nix
@@ -5,13 +5,13 @@
 }:
 
 let
-  version = "9.0.2.508";
-  ffmpegVersion = "9.0.2";
+  version = "9.1.0.534";
+  ffmpegVersion = "9.1";
 in
 
 (ffmpeg-headless.override {
   version = ffmpegVersion;
-  hash = "sha256-/c6cVfMSF6JJxCuJs58bxBlmBXDJ+jbnC4pELB97Qb0=";
+  hash = "sha256-XK9nk9wqoINbMqjTE6dWm4E5b3wmke4vsqeHshgu6UQ=";
 
   buildFfmpeg = false;
   buildFfplay = false;
@@ -28,6 +28,7 @@ in
   withBluray = false;
   withBzlib = false;
   withCudaLLVM = false;
+  withCurl = false;
   withCuvid = false;
   withDrm = false;
   withDvdnav = false;
@@ -49,6 +50,7 @@ in
   withOpenmpt = false;
   withOpus = false;
   withRist = false;
+  withRubberband = false;
   withSoxr = false;
   withSpeex = false;
   withSrt = false;
@@ -77,14 +79,14 @@ in
 
     patches = old.patches ++ [
       (fetchpatch2 {
-        name = "v8.0_dts_es_audio.patch";
-        url = "https://github.com/Openur/ffprobe-static-build/raw/refs/tags/v${version}/patches/v8.0_dts_es_audio.patch";
+        name = "v9.1_dts_es_audio.patch";
+        url = "https://github.com/Openur/ffprobe-static-build/raw/refs/tags/v${version}/patches/v9.1_dts_es_audio.patch";
         hash = "sha256-w7aV2u9N44mKswzzP2bW8CtRa3F/iNMeeiYBM+Bq2XQ=";
       })
       (fetchpatch2 {
-        name = "v8.0_x2645_codec_tag.patch";
-        url = "https://github.com/Openur/ffprobe-static-build/raw/refs/tags/v${version}/patches/v8.0_x2645_codec_tag.patch";
-        hash = "sha256-Bg2cuVedA6zW95VO39UTpATkhWf22Moek9FhdQmYvvM=";
+        name = "v9.1_x2645_codec_tag.patch";
+        url = "https://github.com/Openur/ffprobe-static-build/raw/refs/tags/v${version}/patches/v9.1_x2645_codec_tag.patch";
+        hash = "sha256-oNdmwD4y/vj/XyhZawkFYQcZebB31XKdA0V45mRADMk=";
       })
     ];
 
