From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ffmpeg: drop old patches
Date: Wed, 23 Dec 2026 20:29:44 +0000
Message-ID: <606622.patch.2dfd29b417af@nixpkgs.nixlore.dev>
In-Reply-To: <606622@nixpkgs.nixlore.dev>
References: <606622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606622/commits/2dfd29b417af7bb695626dcef37a6ea2b66019e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56c3c3377cf4bb80cabe9e0c2abd26a047e97910)
---
 pkgs/development/libraries/ffmpeg/generic.nix | 36 -------------------
 1 file changed, 36 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index f42e3680a483..d2cfc1f20eae 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -482,20 +482,6 @@ stdenv.mkDerivation (
           hash = "sha256-ulB5BujAkoRJ8VHou64Th3E94z6m+l6v9DpG7/9nYsM=";
         })
       ]
-      ++ optionals (lib.versionOlder version "7.1.1" && lib.versions.major version != "5") [
-        (fetchpatch2 {
-          name = "texinfo-7.1.patch";
-          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/4d9cdf82ee36a7da4f065821c86165fe565aeac2";
-          hash = "sha256-BZsq1WI6OgtkCQE8koQu0CNcb5c8WgTu/LzQzu6ZLuo=";
-        })
-      ]
-      ++ optionals (lib.versionOlder version "7" && stdenv.hostPlatform.isAarch32) [
-        (fetchpatch2 {
-          name = "binutils-2-43-compat.patch";
-          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/654bd47716c4f36719fb0f3f7fd8386d5ed0b916";
-          hash = "sha256-OLiQHKBNp2p63ZmzBBI4GEGz3WSSP+rMd8ITfZSVRgY=";
-        })
-      ]
       ++ optionals (lib.versionAtLeast version "7.1.1") [
         # Expose a private API for Chromium / Qt WebEngine.
         (fetchpatch2 {
@@ -503,28 +489,6 @@ stdenv.mkDerivation (
           hash = "sha256-DbH6ieJwDwTjKOdQ04xvRcSLeeLP2Z2qEmqeo8HsPr4=";
         })
       ]
-      ++ optionals (lib.versionOlder version "7.1.2") [
-        (fetchpatch2 {
-          name = "unbreak-svt-av1-3.0.0.patch";
-          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/d1ed5c06e3edc5f2b5f3664c80121fa55b0baa95";
-          hash = "sha256-2NVkIhQVS1UQJVYuDdeH+ZvWYKVbtwW9Myu5gx7JnbA=";
-        })
-      ]
-      ++ optionals (lib.versionAtLeast version "6" && lib.versionOlder version "7.1.4") [
-        (fetchpatch2 {
-          name = "svt-av1-4.0.0-compat.patch";
-          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/a5d4c398b411a00ac09d8fe3b66117222323844c";
-          hash = "sha256-peIXXU5+5DRQc3Xdpz5V+xIN7Vohs0Dlal6mHiMryXc=";
-        })
-      ]
-      ++ optionals (lib.versionOlder version "8.1.3") [
-        # Fix CVE-2026-125209
-        (fetchpatch2 {
-          name = "dvdsubenc-byte-alignment.patch";
-          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/8702f12c9daa199cc4d7c17164b13c3cdcdc2436";
-          hash = "sha256-TxBJ8tZUILIbfcpt8PnRYj5uVFO3ZYafOx7PiV3fiuU=";
-        })
-      ]
       ++ optionals (lib.versionAtLeast version "8") [
         # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
