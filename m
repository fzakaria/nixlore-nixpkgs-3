From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mullvad-browser: add support for speech synthesis
Date: Sat, 19 Dec 2026 15:27:48 +0000
Message-ID: <604706.patch.3b3441f21f8e@nixpkgs.nixlore.dev>
In-Reply-To: <604706@nixpkgs.nixlore.dev>
References: <604706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604706/commits/3b3441f21f8efaea9541669e7fe48eeeab0fa957
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a261f0ac0761e2805da84f0df958066875b9e62f)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index e816ec27b1bd..08ca5dbdaf31 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -55,6 +55,9 @@
   libvaSupport ? mediaSupport,
   libva,
 
+  speechSynthesisSupport ? stdenv.hostPlatform.isLinux,
+  speechd-minimal,
+
   # Extra preferences
   extraPrefs ? "",
 }:
@@ -95,6 +98,7 @@ let
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
+    ++ lib.optionals speechSynthesisSupport [ speechd-minimal ]
   );
 
   version = "16.0.4";
