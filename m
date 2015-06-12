From: "Chris Double" <chris.double@double.co.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ImageMagick to 6.9.1-4
Date: Fri, 12 Jun 2015 03:14:57 +0000
Message-ID: <8302.patch.b4b6159afc1a@nixpkgs.nixlore.dev>
In-Reply-To: <8302@nixpkgs.nixlore.dev>
References: <8302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8302/commits/b4b6159afc1a4df9dbfc945309f879fae15677ec
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The archives for 6.9.1-0 seem to be removed from mirrors. Updating
to 6.9.1-4 which does exist on the mirros. This also fixes the
imagemagick mirror entries where some of them don't have the 'releases'
directory and adds a couple of http mirrors.
---
 pkgs/applications/graphics/ImageMagick/default.nix | 6 +++---
 pkgs/build-support/fetchurl/mirrors.nix            | 6 ++++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 7ae24b38c01c..2092fb3a7d8a 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -10,7 +10,7 @@
 
 let
 
-  version = "6.9.1-0";
+  version = "6.9.1-4";
 
   arch =
     if stdenv.system == "i686-linux" then "i686"
@@ -30,8 +30,8 @@ stdenv.mkDerivation rec {
   name = "imagemagick-${version}";
 
   src = fetchurl {
-    url = "mirror://imagemagick/releases/ImageMagick-${version}.tar.xz";
-    sha256 = "03lvj6rxv16xk0dpsbzvm2gq5bggkwff9wqbpkq0znihzijpax1j";
+    url = "mirror://imagemagick/ImageMagick-${version}.tar.xz";
+    sha256 = "1gz4y6njqqn0dj1hglnzranp0gbivxhnpxqg0i2cwsc00mw395vl";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 0e2a6e756f6a..844390a6e5fc 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -151,9 +151,11 @@ rec {
 
   # ImageMagick mirrors, see http://www.imagemagick.org/script/download.php.
   imagemagick = [
+    http://ftp.surfnet.nl/pub/ImageMagick/
+    http://www.imagemagick.org/download/
     ftp://ftp.nluug.nl/pub/ImageMagick/
-    ftp://ftp.imagemagick.org/pub/ImageMagick/
-    ftp://ftp.imagemagick.net/pub/ImageMagick/
+    ftp://ftp.imagemagick.org/pub/ImageMagick/releases/
+    ftp://ftp.imagemagick.net/pub/ImageMagick/releases/
     ftp://ftp.sunet.se/pub/multimedia/graphics/ImageMagick/
   ];
 
