From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/60] mate.mate-media: 1.20.2 -> 1.22.1
Date: Sun, 21 Apr 2019 15:48:32 +0000
Message-ID: <59966.patch.d74f12e002db@nixpkgs.nixlore.dev>
In-Reply-To: <59966@nixpkgs.nixlore.dev>
References: <59966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59966/commits/d74f12e002db47892d218da4827ed13619b48e7e
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-media/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/mate-media/default.nix b/pkgs/desktops/mate/mate-media/default.nix
index 461f8d7f889f..c8d9f6e31698 100644
--- a/pkgs/desktops/mate/mate-media/default.nix
+++ b/pkgs/desktops/mate/mate-media/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "mate-media-${version}";
-  version = "1.20.2";
+  version = "1.22.1";
 
   src = fetchurl {
     url = "http://pub.mate-desktop.org/releases/${mate.getRelease version}/${name}.tar.xz";
-    sha256 = "06fka82smrphzj4dz9dw1566kmdscxvxl0rchj9qxg7aidy0rmnv";
+    sha256 = "13g1n2ddgr1yxgl4fsqj3sgb9344b756kam9v3sq6vh0bxlr4yf2";
   };
 
   buildInputs = [
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
     libcanberra-gtk3
     gtk3
     mate.libmatemixer
+    mate.mate-panel
     mate.mate-desktop
   ];
 
