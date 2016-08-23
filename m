From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openclonk5.4: init at 5.4.1
Date: Tue, 23 Aug 2016 04:07:40 +0000
Message-ID: <17931.patch.180f794e09a2@nixpkgs.nixlore.dev>
In-Reply-To: <17931@nixpkgs.nixlore.dev>
References: <17931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17931/commits/180f794e09a209fef661439d3012c829927e4c47
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openclonk/5.4.nix    | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/games/openclonk/5.4.nix

diff --git a/pkgs/games/openclonk/5.4.nix b/pkgs/games/openclonk/5.4.nix
new file mode 100644
index 000000000000..255dbea14532
--- /dev/null
+++ b/pkgs/games/openclonk/5.4.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, cmake, gnome, boost155, pcre, freetype, mesa, glew, glib, gtk2, libjpeg, libpng, SDL, SDL_mixer, libupnp, xorg, zlib, pkgconfig, gtest, libxml2}:
+
+stdenv.mkDerivation rec {
+  version = "5.4.1";
+  name = "openclonk-${version}";
+
+  src = fetchurl {
+    url = "http://archive.ubuntu.com/ubuntu/pool/universe/o/openclonk/openclonk_${version}.orig.tar.xz";
+    sha256 = "12cq3y7djbiv7rzjspqyb053cj5vg3s5pallycip93y1m1w7i9bz";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    cmake boost155 gnome.gtksourceview pcre freetype mesa glew glib gtk2 libjpeg
+    libpng SDL SDL_mixer libupnp xorg.libX11 xorg.libXrandr xorg.libpthreadstubs
+    xorg.libXdmcp libxml2 zlib pkgconfig gtest
+  ];
+
+  postInstall = "mv -v $out/games/openclonk $out/bin/";
+
+  meta = with stdenv.lib; {
+    description = "Free multiplayer action game in which you control clonks, small but witty and nimble humanoid beings";
+    homepage = "http://openclonk.org";
+    license = licenses.isc;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0be3a9cb4db..30a80d557e72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15839,6 +15839,7 @@ in
 
   openlierox = callPackage ../games/openlierox { };
 
+  openclonk54 = callPackage ../games/openclonk/5.4.nix { boost155 = boost155.override { enableStatic = true; }; };
   openclonk = callPackage ../games/openclonk { };
 
   openmw = callPackage ../games/openmw { };
