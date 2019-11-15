From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ! nits, enable darwin
Date: Fri, 15 Nov 2019 15:46:02 +0000
Message-ID: <73461.patch.03421fb38609@nixpkgs.nixlore.dev>
In-Reply-To: <73461@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461/commits/03421fb38609ff903427719574613a69569c6e3e
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/pplatex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
index 2c0b9e53891b..d815c0b3fe1e 100644
--- a/pkgs/tools/typesetting/tex/pplatex/default.nix
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, pcre, }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, pcre }:
+
 stdenv.mkDerivation rec {
   pname = "pplatex";
   version = "unstable-2015-09-14";
@@ -26,7 +27,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/stefanhepp/pplatex";
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.srgom ];
-    platforms = platforms.linux;
+    platforms = platforms.darwin;
   };
 }
-
