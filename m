From: "Ben Backhouse" <bennylb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: add scour as optional dependency
Date: Thu, 08 Nov 2018 13:41:23 +0000
Message-ID: <49903.patch.d11a9b9a583c@nixpkgs.nixlore.dev>
In-Reply-To: <49903@nixpkgs.nixlore.dev>
References: <49903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49903/commits/d11a9b9a583cd1afa36b72838562bf0ee12a98d7
X-GitHub-Login: bennylb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 48ec2a5a014d..d117e71b5a92 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -3,10 +3,12 @@
 , glibmm, libsigcxx, lcms, boost, gettext, makeWrapper
 , gsl, python2, poppler, imagemagick, libwpg, librevenge
 , libvisio, libcdr, libexif, potrace, cmake, hicolor-icon-theme
+, scourSupport ? true
 }:
 
 let
-  python2Env = python2.withPackages(ps: with ps; [ numpy lxml ]);
+  python2Env = python2.withPackages(ps: with ps;
+    [ numpy lxml ] ++ stdenv.lib.optional scourSupport scour);
 in
 
 stdenv.mkDerivation rec {
