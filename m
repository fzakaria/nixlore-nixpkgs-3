From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqiv: Add dependencies so all backends are available
Date: Thu, 14 Dec 2017 19:55:25 +0000
Message-ID: <32678.patch.e11be36eaffd@nixpkgs.nixlore.dev>
In-Reply-To: <32678@nixpkgs.nixlore.dev>
References: <32678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32678/commits/e11be36eaffd616696452813da5d0178cd6ffce5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pqiv/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/pqiv/default.nix b/pkgs/applications/graphics/pqiv/default.nix
index 97c9a5370bd2..03d49ad41ca5 100644
--- a/pkgs/applications/graphics/pqiv/default.nix
+++ b/pkgs/applications/graphics/pqiv/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchFromGitHub, getopt, which, pkgconfig, gtk3 } :
+{ stdenv, fetchFromGitHub, getopt, which, pkgconfig, gtk3,
+ffmpeg, imagemagick, libarchive, libspectre, libwebp, poppler
+}:
 
 stdenv.mkDerivation (rec {
   name = "pqiv-${version}";
@@ -12,7 +14,10 @@ stdenv.mkDerivation (rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ getopt which gtk3 ];
+  buildInputs = [
+    getopt which gtk3
+    ffmpeg imagemagick libarchive libspectre libwebp poppler
+  ];
 
   prePatch = "patchShebangs .";
 
