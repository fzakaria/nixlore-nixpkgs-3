From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] Revert "abook: fix compiling with gcc5"
Date: Tue, 09 Feb 2016 15:48:12 +0000
Message-ID: <12895.patch.1f978b742206@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/1f978b7422061b055cbb092789d2bc4792fe8940
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 37918bdc7a09e34985c57a3fe64000edf92362b3.

has been fixed on master differently
---
 pkgs/applications/misc/abook/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/abook/default.nix b/pkgs/applications/misc/abook/default.nix
index c9d35efc6cd0..2c4bc0f21284 100644
--- a/pkgs/applications/misc/abook/default.nix
+++ b/pkgs/applications/misc/abook/default.nix
@@ -19,11 +19,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ ncurses readline ];
 
-  # Changed inline semantics in GCC5, need to export symbols for inline funcs
-  postPatch = ''
-    substituteInPlace database.c --replace inline extern
-  '';
-
   meta = {
     homepage = "http://abook.sourceforge.net/";
     description = "Text-based addressbook program designed to use with mutt mail client";
