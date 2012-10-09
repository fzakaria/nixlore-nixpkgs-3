From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] libav: Update to 0.8.3
Date: Tue, 09 Oct 2012 10:13:49 +0000
Message-ID: <142.patch.26ca9c260ae0@nixpkgs.nixlore.dev>
In-Reply-To: <142@nixpkgs.nixlore.dev>
References: <142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142/commits/26ca9c260ae08591115e344f126f71ae929de725
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libav/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
index 3fb1650bf46f..0d6ee95e8496 100644
--- a/pkgs/development/libraries/libav/default.nix
+++ b/pkgs/development/libraries/libav/default.nix
@@ -17,11 +17,11 @@ assert x264Support -> x264 != null;
 assert xvidSupport -> xvidcore != null;
 
 stdenv.mkDerivation rec {
-  name = "libav-0.7";
+  name = "libav-0.8.3";
   
   src = fetchurl {
     url = "http://libav.org/releases/${name}.tar.xz";
-    sha256 = "04pl6y53xh6xmwzz0f12mg5vh62ylp5zwwinj6dxzd8pnbjg4lsz";
+    sha256 = "107ha49d0bwy02k0ishwyvgss52sfhzh3fxghw2cnvg5nn5zra9p";
   };
 
   # `--enable-gpl' (as well as the `postproc' and `swscale') mean that
@@ -31,8 +31,6 @@ stdenv.mkDerivation rec {
     "--enable-gpl"
     "--enable-postproc"
     "--enable-swscale"
-    "--disable-ffserver"
-    "--disable-ffplay"
     "--enable-shared"
     "--enable-runtime-cpudetect"
   ]
