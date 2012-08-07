From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] libav: Update to version 0.8.3.
Date: Tue, 07 Aug 2012 10:32:30 +0000
Message-ID: <90.patch.98738b2f7f40@nixpkgs.nixlore.dev>
In-Reply-To: <90@nixpkgs.nixlore.dev>
References: <90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90/commits/98738b2f7f40cb7428c49db852d8acec79c4c9e2
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst-ffmpeg requires the 0.8 branch of libav, so we're updating it aswell,
looking forward for even more builds to break badly.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/libav/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
index 3fb1650bf46f..649eff911527 100644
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
+    sha256 = "37a9fc8bb5e56dcb0487afbb013f745a14addff61cea08a6009e2fd01251f080";
   };
 
   # `--enable-gpl' (as well as the `postproc' and `swscale') mean that
@@ -31,8 +31,8 @@ stdenv.mkDerivation rec {
     "--enable-gpl"
     "--enable-postproc"
     "--enable-swscale"
-    "--disable-ffserver"
-    "--disable-ffplay"
+    "--disable-avserver"
+    "--disable-avplay"
     "--enable-shared"
     "--enable-runtime-cpudetect"
   ]
