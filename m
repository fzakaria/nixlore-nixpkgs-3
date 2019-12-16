From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: fix darwin build
Date: Mon, 16 Dec 2019 06:02:25 +0000
Message-ID: <75747.patch.9e71dcd93322@nixpkgs.nixlore.dev>
In-Reply-To: <75747@nixpkgs.nixlore.dev>
References: <75747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75747/commits/9e71dcd933222e65d6f752ab8d2be7da2c9cbf72
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index ecb0f16c72c5..cb34fb31bab4 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -33,8 +33,10 @@ in stdenv.mkDerivation rec {
     CoreGraphics
     CoreText
   ]);
-  propagatedBuildInputs = [ cairo glib libintl harfbuzz ] ++
-    optional x11Support libXft;
+  propagatedBuildInputs = [ cairo glib libintl ]
+  ++ optional x11Support libXft
+  # darwin needs harfbuzz to be compiled with coretext
+  ++ (if stdenv.isDarwin then [ harfbuzzFull ] else [ harfbuzz ]);
 
   mesonFlags = [
     "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
