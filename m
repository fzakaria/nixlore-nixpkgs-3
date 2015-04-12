From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] pango: Remove dependency on X for cross-mingw.
Date: Sun, 12 Apr 2015 06:45:28 +0000
Message-ID: <7334.patch.f9898a2bfbfc@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/f9898a2bfbfcf02c8dec906eee95e3d621a76376
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously, X libraries aren't available for Windows. There are X servers
for Windows though, but that's not what we'd usually want.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/pango/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 87187667a922..99fd974ce412 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -5,6 +5,8 @@
 let
   ver_maj = "1.36";
   ver_min = "8";
+
+  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
 in
 stdenv.mkDerivation rec {
   name = "pango-${ver_maj}.${ver_min}";
@@ -18,7 +20,8 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.isDarwin [ fontconfig ];
   nativeBuildInputs = [ pkgconfig ];
 
-  propagatedBuildInputs = [ x11 glib cairo libpng fontconfig freetype harfbuzz ] ++ libintlOrEmpty;
+  propagatedBuildInputs = [ glib cairo libpng fontconfig freetype harfbuzz ]
+    ++ libintlOrEmpty ++ stdenv.lib.optional (!isCrossWin) x11;
 
   enableParallelBuilding = true;
 
