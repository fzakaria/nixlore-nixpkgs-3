From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/50] Remove kde4.libalkimia
Date: Sun, 19 Feb 2017 00:47:04 +0000
Message-ID: <22977.patch.33e62902a0eb@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/33e62902a0ebc77302475fe93b9f89337c76b123
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- No longer used
---
 .../libraries/libalkimia/default.nix          | 19 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/libalkimia/default.nix

diff --git a/pkgs/development/libraries/libalkimia/default.nix b/pkgs/development/libraries/libalkimia/default.nix
deleted file mode 100644
index bcb699da828f..000000000000
--- a/pkgs/development/libraries/libalkimia/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, fetchurl, automoc4, cmake, perl, pkgconfig, kdelibs, gmpxx }:
-
-stdenv.mkDerivation rec {
-  name = "libalkimia-4.3.2";
-
-  src = fetchurl {
-    url = "http://kde-apps.org/CONTENT/content-files/137323-${name}.tar.bz2";
-    sha256 = "1p7bzi6mz5ymsfsxikk8m1cvi35zirb4fps9axkqlm6mjbwrldv4";
-  };
-
-  patchPhase = "sed -e 's/KDE4_DATA_DIR/DATA_INSTALL_DIR/' -i CMakeLists.txt";
-  nativeBuildInputs = [ automoc4 cmake perl pkgconfig ];
-  buildInputs = [ kdelibs gmpxx ];
-
-  meta = {
-    maintainers = [ stdenv.lib.maintainers.urkud ];
-    inherit (kdelibs.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b1e96e4330a..b8db8eb099d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16719,8 +16719,6 @@ with pkgs;
 
         krusader = callPackage ../applications/misc/krusader { };
 
-        libalkimia = callPackage ../development/libraries/libalkimia { };
-
         libktorrent = callPackage ../development/libraries/libktorrent {
           boost = boost155;
         };
