From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] farsight2: remove
Date: Tue, 29 Aug 2017 17:35:47 +0000
Message-ID: <28696.patch.114f3c75eca8@nixpkgs.nixlore.dev>
In-Reply-To: <28696@nixpkgs.nixlore.dev>
References: <28696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28696/commits/114f3c75eca8cae5850bb609bd98e99ce581e6ac
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Farsight was renamed to Farstream long ago. The old version is unnecessary and so
outdated it was removed even from Debian.
---
 .../libraries/farsight2/default.nix           | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/development/libraries/farsight2/default.nix

diff --git a/pkgs/development/libraries/farsight2/default.nix b/pkgs/development/libraries/farsight2/default.nix
deleted file mode 100644
index 9ff57257e03b..000000000000
--- a/pkgs/development/libraries/farsight2/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, libnice, pkgconfig, python2Packages, gstreamer, gst-plugins-base
-, gst-python, gupnp_igd }:
-
-let
-  inherit (python2Packages) python pygobject2;
-in stdenv.mkDerivation rec {
-  name = "farsight2-0.0.31";
-  
-  src = fetchurl {
-    url = "http://farsight.freedesktop.org/releases/farsight2/${name}.tar.gz";
-    sha256 = "16qz4x14rdycm4nrn5wx6k2y22fzrazsbmihrxdwafx9cyf23kjm";
-  };
-
-  buildInputs = [ libnice python pygobject2 gst-python gupnp_igd ];
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  propagatedBuildInputs = [ gstreamer gst-plugins-base ];
-
-  meta = {
-    homepage = http://farsight.freedesktop.org/wiki/;
-    description = "Audio/Video Communications Framework";
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b180ad5dd640..e68251fae7e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7817,8 +7817,6 @@ with pkgs;
 
   farbfeld = callPackage ../development/libraries/farbfeld { };
 
-  farsight2 = callPackage ../development/libraries/farsight2 { };
-
   farstream = callPackage ../development/libraries/farstream {
     inherit (gst_all_1)
       gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad
