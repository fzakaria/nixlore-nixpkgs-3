From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] uim: use system expat
Date: Tue, 05 Dec 2017 12:17:28 +0000
Message-ID: <32339.patch.8c877804e3d5@nixpkgs.nixlore.dev>
In-Reply-To: <32339@nixpkgs.nixlore.dev>
References: <32339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32339/commits/8c877804e3d5c07a82f1e913162af3eeaf309508
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/uim/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 5a13eccb9779..b383b4739076 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, intltool, pkgconfig, cmake
-, ncurses, m17n_lib, m17n_db
+, ncurses, m17n_lib, m17n_db, expat
 , withAnthy ? true, anthy ? null
 , withGtk ? true
 , withGtk2 ? withGtk, gtk2 ? null
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     cmake
     m17n_lib
     m17n_db
+    expat
   ]
   ++ optional withAnthy anthy
   ++ optional withGtk2 gtk2
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     "--with-skk"
     "--with-x"
     "--with-xft"
+    "--with-expat=${expat.dev}"
   ]
   ++ optional withAnthy "--with-anthy-utf8"
   ++ optional withGtk2 "--with-gtk2"
