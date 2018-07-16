From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pulseeffects: depend on hicolor-icon-theme
Date: Mon, 16 Jul 2018 18:57:40 +0000
Message-ID: <43633.patch.3d7916824ea7@nixpkgs.nixlore.dev>
In-Reply-To: <43633@nixpkgs.nixlore.dev>
References: <43633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43633/commits/3d7916824ea78eda67604d36fb7599ecb7c6b9f5
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids conflicts on `share/icons/hicolor/icon-theme.cache`.
---
 pkgs/applications/audio/pulseeffects/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/pulseeffects/default.nix b/pkgs/applications/audio/pulseeffects/default.nix
index 6a1237dd9b36..c9d4e5ccc5f8 100644
--- a/pkgs/applications/audio/pulseeffects/default.nix
+++ b/pkgs/applications/audio/pulseeffects/default.nix
@@ -27,6 +27,7 @@
 , zam-plugins
 , rubberband
 , mda_lv2
+, hicolor-icon-theme
 }:
 
 let
@@ -75,6 +76,7 @@ in stdenv.mkDerivation rec {
     boost
     fftwFloat
     zita-convolver
+    hicolor-icon-theme
   ];
 
   postPatch = ''
