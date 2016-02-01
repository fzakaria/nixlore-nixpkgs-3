From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/91] qt54.qtbase: don't propagate makeWrapper dependency
Date: Mon, 01 Feb 2016 03:20:19 +0000
Message-ID: <12740.patch.67d5a026caa2@nixpkgs.nixlore.dev>
In-Reply-To: <12740@nixpkgs.nixlore.dev>
References: <12740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12740/commits/67d5a026caa2c9153304ba757c0743604fc61450
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how it even got here; it's certainly not necessary!
---
 pkgs/development/libraries/qt-5/5.4/qtbase/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.4/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.4/qtbase/default.nix
index eabc03b2b327..689ae1737940 100644
--- a/pkgs/development/libraries/qt-5/5.4/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-5/5.4/qtbase/default.nix
@@ -197,8 +197,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ python perl pkgconfig ];
 
-  propagatedNativeBuildInputs = [ makeWrapper ];
-
   # freetype-2.5.4 changed signedness of some struct fields
   NIX_CFLAGS_COMPILE = "-Wno-error=sign-compare";
 
