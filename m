From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midori: add adwaita-icon-theme for fallback
Date: Thu, 05 Dec 2019 21:32:27 +0000
Message-ID: <75065.patch.3a2a71f6d956@nixpkgs.nixlore.dev>
In-Reply-To: <75065@nixpkgs.nixlore.dev>
References: <75065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75065/commits/3a2a71f6d956ea0df2868bfdeb996e7701f9583f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we get lots of missing icons.
---
 pkgs/applications/networking/browsers/midori/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/midori/default.nix b/pkgs/applications/networking/browsers/midori/default.nix
index 1d1928d168b6..cfb01aae4dad 100644
--- a/pkgs/applications/networking/browsers/midori/default.nix
+++ b/pkgs/applications/networking/browsers/midori/default.nix
@@ -16,6 +16,7 @@
 , glib-networking
 , json-glib
 , libarchive
+, gnome3
 }:
 
 stdenv.mkDerivation rec {
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     webkitgtk
     json-glib
     libarchive
+    gnome3.adwaita-icon-theme
   ];
 
   meta = with stdenv.lib; {
