From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supertux: rename directory like upstream
Date: Fri, 30 Sep 2016 00:30:25 +0000
Message-ID: <19092.patch.055c435dd081@nixpkgs.nixlore.dev>
In-Reply-To: <19092@nixpkgs.nixlore.dev>
References: <19092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19092/commits/055c435dd081211b788d6897e5d997d700d9a8a0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/super-tux/default.nix | 32 --------------------------------
 pkgs/games/supertux/default.nix  | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +-
 3 files changed, 33 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/games/super-tux/default.nix
 create mode 100644 pkgs/games/supertux/default.nix

diff --git a/pkgs/games/super-tux/default.nix b/pkgs/games/super-tux/default.nix
deleted file mode 100644
index 043861b6166b..000000000000
--- a/pkgs/games/super-tux/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchurl, cmake, pkgconfig, SDL2, SDL2_image , curl
-, libogg, libvorbis, mesa, openal, boost, glew
-}:
-
-stdenv.mkDerivation rec {
-  name = "supertux-${version}";
-  version = "0.5.0";
-
-  src = fetchurl {
-    url = "https://github.com/SuperTux/supertux/releases/download/v${version}/SuperTux-v${version}-Source.tar.gz";
-    sha256 = "0fx7c7m6mfanqy7kln7yf6abb5l3r68picf32js2yls11jj0vbng";
-  };
-
-  nativeBuildInputs = [ pkgconfig cmake ];
-
-  buildInputs = [ SDL2 SDL2_image curl libogg libvorbis mesa openal boost glew ];
-
-  cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
-
-  postInstall = ''
-    mkdir $out/bin
-    ln -s $out/games/supertux2 $out/bin
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Classic 2D jump'n run sidescroller game";
-    homepage = http://supertux.github.io/;
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ pSub ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/games/supertux/default.nix b/pkgs/games/supertux/default.nix
new file mode 100644
index 000000000000..043861b6166b
--- /dev/null
+++ b/pkgs/games/supertux/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, cmake, pkgconfig, SDL2, SDL2_image , curl
+, libogg, libvorbis, mesa, openal, boost, glew
+}:
+
+stdenv.mkDerivation rec {
+  name = "supertux-${version}";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/SuperTux/supertux/releases/download/v${version}/SuperTux-v${version}-Source.tar.gz";
+    sha256 = "0fx7c7m6mfanqy7kln7yf6abb5l3r68picf32js2yls11jj0vbng";
+  };
+
+  nativeBuildInputs = [ pkgconfig cmake ];
+
+  buildInputs = [ SDL2 SDL2_image curl libogg libvorbis mesa openal boost glew ];
+
+  cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
+
+  postInstall = ''
+    mkdir $out/bin
+    ln -s $out/games/supertux2 $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Classic 2D jump'n run sidescroller game";
+    homepage = http://supertux.github.io/;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ pSub ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e38a9c31d885..ec335b34274c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15577,7 +15577,7 @@ in
     };
   };
 
-  superTux = callPackage ../games/super-tux { };
+  superTux = callPackage ../games/supertux { };
 
   superTuxKart = callPackage ../games/super-tux-kart { };
 
