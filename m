From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: mitigation for CVE-2026-125209
Date: Wed, 23 Dec 2026 20:16:15 +0000
Message-ID: <606607.patch.430ee98cd324@nixpkgs.nixlore.dev>
In-Reply-To: <606607@nixpkgs.nixlore.dev>
References: <606607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606607/commits/430ee98cd3247122431fc03cfe67b3831b929bfe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream patch to fix dvdsubenc byte alignment issues, which was not yet
backported to any versions below ffmpeg 8.
As this corner of ffmpeg hasn't been touched in 14 years, it still applies
cleanly.

(cherry picked from commit 7a2a0e911c1a0e121a609afb0ddd0cbcdfdb4b0a)
---
 pkgs/development/libraries/ffmpeg/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 78e88d9af700..f42e3680a483 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -517,6 +517,14 @@ stdenv.mkDerivation (
           hash = "sha256-peIXXU5+5DRQc3Xdpz5V+xIN7Vohs0Dlal6mHiMryXc=";
         })
       ]
+      ++ optionals (lib.versionOlder version "8.1.3") [
+        # Fix CVE-2026-125209
+        (fetchpatch2 {
+          name = "dvdsubenc-byte-alignment.patch";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/8702f12c9daa199cc4d7c17164b13c3cdcdc2436";
+          hash = "sha256-TxBJ8tZUILIbfcpt8PnRYj5uVFO3ZYafOx7PiV3fiuU=";
+        })
+      ]
       ++ optionals (lib.versionAtLeast version "8") [
         # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
