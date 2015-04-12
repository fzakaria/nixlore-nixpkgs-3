From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] harfbuzz: Don't use on graphite2 on cross-wingw.
Date: Sun, 12 Apr 2015 06:45:27 +0000
Message-ID: <7334.patch.2492affd7158@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/2492affd71582c1a22eead43302a387afdecb97d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I didn't get graphite2 to compile using mingw-w64, so until we
get it to compile I think we can live without it for now.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/harfbuzz/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 311bfe2c209d..5b419f7f96ef 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -7,7 +7,11 @@
 # TODO: split non-icu and icu lib into different outputs?
 # (icu is a ~30 MB dependency, the rest is very small in comparison)
 
-stdenv.mkDerivation rec {
+let
+  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
+  useGraphite2 = withGraphite2 && !isCrossWin;
+
+in stdenv.mkDerivation rec {
   name = "harfbuzz-0.9.40";
 
   src = fetchurl {
@@ -16,14 +20,14 @@ stdenv.mkDerivation rec {
   };
 
   configureFlags = [
-    ( "--with-graphite2=" + (if withGraphite2 then "yes" else "no") ) # not auto-detected by default
+    ( "--with-graphite2=" + (if useGraphite2  then "yes" else "no") ) # not auto-detected by default
     ( "--with-icu=" +       (if withIcu       then "yes" else "no") )
   ];
 
   buildInputs = [ pkgconfig glib freetype cairo ] # recommended by upstream
     ++ libintlOrEmpty;
   propagatedBuildInputs = []
-    ++ stdenv.lib.optional withGraphite2 graphite2
+    ++ stdenv.lib.optional useGraphite2 graphite2
     ++ stdenv.lib.optional withIcu icu
     ;
 
