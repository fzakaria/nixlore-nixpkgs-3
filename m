From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseeffects: add `gnome.defaultIconTheme` to `buildInputs`
Date: Sat, 12 Jan 2019 22:44:38 +0000
Message-ID: <53857.patch.915f374d8297@nixpkgs.nixlore.dev>
In-Reply-To: <53857@nixpkgs.nixlore.dev>
References: <53857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53857/commits/915f374d82973ec942e7de4386e6af544b7bbc3a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes missing icons on non-GNOME environments.
---
 pkgs/applications/audio/pulseeffects/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/pulseeffects/default.nix b/pkgs/applications/audio/pulseeffects/default.nix
index 36215914838d..1a1a6eadb38b 100644
--- a/pkgs/applications/audio/pulseeffects/default.nix
+++ b/pkgs/applications/audio/pulseeffects/default.nix
@@ -32,6 +32,7 @@
 , rubberband
 , mda_lv2
 , hicolor-icon-theme
+, gnome3
 }:
 
 let
@@ -85,6 +86,7 @@ in stdenv.mkDerivation rec {
     fftwFloat
     zita-convolver
     hicolor-icon-theme
+    gnome3.defaultIconTheme
   ];
 
   postPatch = ''
