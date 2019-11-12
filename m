From: "Alexandre Joannou" <aj443@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texstudio: fix qt wrapping explicitly receiving qt attributes
Date: Tue, 12 Nov 2019 16:24:11 +0000
Message-ID: <73298.patch.3b7b7500514c@nixpkgs.nixlore.dev>
In-Reply-To: <73298@nixpkgs.nixlore.dev>
References: <73298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73298/commits/3b7b7500514cb7f66c38be8b1d3a8243f82594bd
X-GitHub-Login: gameboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkDerivation fixes the qt wrapping issue
---
 pkgs/applications/editors/texstudio/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 04e2cb45e283..5a3ff7dc4f11 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchFromGitHub, qt5, poppler, zlib, pkgconfig}:
+{ stdenv, fetchFromGitHub, mkDerivation, qmake, qtbase, qtscript, qtsvg,
+  poppler, zlib, pkgconfig }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "texstudio";
   version = "2.12.16";
 
@@ -11,8 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "0ck65fvz6mzfpqdb1ndgyvgxdnslrwhdr1swgck4gaghcrgbg3gq";
   };
 
-  nativeBuildInputs = [ qt5.qmake pkgconfig ];
-  buildInputs = [ qt5.qtbase qt5.qtscript qt5.qtsvg poppler zlib ];
+  nativeBuildInputs = [ qmake pkgconfig ];
+  buildInputs = [ qtbase qtscript qtsvg poppler zlib ];
 
   qmakeFlags = [ "NO_APPDATA=True" ];
 
