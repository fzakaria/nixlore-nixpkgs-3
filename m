From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] scummvm: fix darwin builds
Date: Mon, 07 Mar 2016 03:00:29 +0000
Message-ID: <13727.patch.65c2f7d04bbc@nixpkgs.nixlore.dev>
In-Reply-To: <13727@nixpkgs.nixlore.dev>
References: <13727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13727/commits/65c2f7d04bbcc4d4d2fb19157ea11cd4f329c90f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scummvm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
index 42fa98e372d1..63f0e27de1e3 100644
--- a/pkgs/games/scummvm/default.nix
+++ b/pkgs/games/scummvm/default.nix
@@ -2,13 +2,14 @@
 
 stdenv.mkDerivation rec {
   name = "scummvm-1.7.0";
-  
+
   src = fetchurl {
     url = "mirror://sourceforge/scummvm/${name}.tar.bz2";
     sha256 = "d9ff0e8cf911afa466d5456d28fef692a17d47ddecfd428bf2fef591237c2e66";
   };
-  
-  buildInputs = [ SDL zlib libmpeg2 libmad libogg libvorbis flac alsaLib ];
+
+  buildInputs = [ SDL zlib libmpeg2 libmad libogg libvorbis flac ]
+    ++ stdenv.lib.optionals stdenv.isLinux [ alsaLib ];
 
   crossAttrs = {
     preConfigure = ''
@@ -27,4 +28,3 @@ stdenv.mkDerivation rec {
     homepage = http://www.scummvm.org/;
   };
 }
-
