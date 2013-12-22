From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Introduced Pulseaudio and Portaudio support
Date: Sun, 22 Dec 2013 21:07:41 +0000
Message-ID: <1400.patch.e3e9ba42e7d5@nixpkgs.nixlore.dev>
In-Reply-To: <1400@nixpkgs.nixlore.dev>
References: <1400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1400/commits/e3e9ba42e7d5a93e0a44a993bd151368964b05e2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/aegisub/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
index 15f581bddcab..ce012dd9e49a 100644
--- a/pkgs/applications/video/aegisub/default.nix
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -8,6 +8,8 @@
 , automationSupport ? true, lua ? null 
 , openalSupport ? false, openal ? null
 , alsaSupport ? true, alsaLib ? null
+, pulseaudioSupport ? true, pulseaudio ? null
+, portaudioSupport ? false, portaudio ? null
 }:
 
 assert spellChecking -> (hunspell != null);
@@ -32,6 +34,8 @@ stdenv.mkDerivation rec {
   ++ optional automationSupport lua
   ++ optional openalSupport openal
   ++ optional alsaSupport alsaLib
+  ++ optional pulseaudioSupport pulseaudio
+  ++ optional portaudioSupport portaudio
   ;
 
   NIX_LDFLAGS = "-liconv -lavutil -lavformat -lavcodec -lswscale -lz -lm";
