From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] enlightenment.efl: use the default tpe of OpenGL support: es-egl
Date: Wed, 13 May 2020 18:55:24 +0000
Message-ID: <87757.patch.4e02f045b63b@nixpkgs.nixlore.dev>
In-Reply-To: <87757@nixpkgs.nixlore.dev>
References: <87757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87757/commits/4e02f045b63bc44e0d0c625f8c923629f0178326
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the Debian package full OpenGL is no longer supported on Linux.
---
 pkgs/desktops/enlightenment/efl.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/efl.nix b/pkgs/desktops/enlightenment/efl.nix
index be025ead407c..cc66ee7e24a0 100644
--- a/pkgs/desktops/enlightenment/efl.nix
+++ b/pkgs/desktops/enlightenment/efl.nix
@@ -147,7 +147,6 @@ stdenv.mkDerivation rec {
     "-D ecore-imf-loaders-disabler=ibus,scim" # ibus is disalbed by default, scim is not availabe in nixpkgs
     "-D embedded-lz4=false"
     "-D fb=true"
-    "-D opengl=full"
     "-D sdl=true"
   ];
 
