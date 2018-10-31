From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shutter: use procps as build input
Date: Wed, 31 Oct 2018 19:06:32 +0000
Message-ID: <49546.patch.2b0ecb1f12ed@nixpkgs.nixlore.dev>
In-Reply-To: <49546@nixpkgs.nixlore.dev>
References: <49546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49546/commits/2b0ecb1f12ed60a0cb2ed9ca819ed1ebd04a3459
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

procps-ng actually is an alias to procps attr name
---
 pkgs/applications/graphics/shutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/shutter/default.nix b/pkgs/applications/graphics/shutter/default.nix
index 0370e186de23..7e7bf644ce79 100644
--- a/pkgs/applications/graphics/shutter/default.nix
+++ b/pkgs/applications/graphics/shutter/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, perl, perlPackages, makeWrapper, imagemagick, gdk_pixbuf, librsvg
-, hicolor-icon-theme, procps-ng
+, hicolor-icon-theme, procps
 }:
 
 let
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl procps-ng gdk_pixbuf librsvg ] ++ perlModules;
+  buildInputs = [ perl procps gdk_pixbuf librsvg ] ++ perlModules;
 
   installPhase = ''
     mkdir -p "$out"
