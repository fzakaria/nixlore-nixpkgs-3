From: "Pavel Platto" <hinidu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Unity3D: coreutils, gnugrep and gnused are available via stdenv
Date: Wed, 17 Oct 2018 20:25:46 +0000
Message-ID: <48643.patch.5e05fa4c1337@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643/commits/5e05fa4c1337de8932e01600f0dfd609b7af895d
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unity3d/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/unity3d/default.nix b/pkgs/development/tools/unity3d/default.nix
index 55ec431e8f08..04229a7a4c42 100644
--- a/pkgs/development/tools/unity3d/default.nix
+++ b/pkgs/development/tools/unity3d/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, coreutils, file, getopt, gnugrep, gnused
+{ stdenv, lib, fetchurl, makeWrapper, file, getopt
 , gtk2, gdk_pixbuf, glib, libGLU, nss, nspr, udev, tbb
 , alsaLib, GConf, cups, libcap, fontconfig, freetype, pango
 , cairo, dbus, expat, zlib, libpng12, nodejs, gnutar, gcc, gcc_32bit
@@ -31,7 +31,7 @@ in stdenv.mkDerivation rec {
 
   nosuidLib = ./unity-nosuid.c;
 
-  nativeBuildInputs = [ makeWrapper coreutils file getopt gnugrep gnused ];
+  nativeBuildInputs = [ makeWrapper file getopt ];
 
   outputs = [ "out" ];
 
