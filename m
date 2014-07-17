From: "Eugene Akentyev" <ak3ntev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Heroes Of Newerth.
Date: Thu, 17 Jul 2014 01:50:10 +0000
Message-ID: <3304.patch.cb623184fd11@nixpkgs.nixlore.dev>
In-Reply-To: <3304@nixpkgs.nixlore.dev>
References: <3304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3304/commits/cb623184fd11a168f4d75f8419a124009d65bcf0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/heroesofnewerth/default.nix | 54 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/games/heroesofnewerth/default.nix

diff --git a/pkgs/games/heroesofnewerth/default.nix b/pkgs/games/heroesofnewerth/default.nix
new file mode 100644
index 000000000000..a19fbc439aee
--- /dev/null
+++ b/pkgs/games/heroesofnewerth/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchurl, buildEnv, makeWrapper, unzip, xlibs, ncurses, libxml2
+, freetype, zlib, glibc, fontconfig, atk, glib, pango, gdk_pixbuf, cairo
+, nss, nspr, gnome3, alsaLib, dbus_glib, bzip2, mesa, gnome
+}:
+
+let
+  libPath = stdenv.lib.makeLibraryPath [
+      stdenv.gcc.gcc xlibs.libX11 xlibs.libXrender xlibs.libXdmcp xlibs.libXau xlibs.libxcb xlibs.libXext xlibs.libXScrnSaver
+      freetype glibc fontconfig gnome.gtk
+];
+  ld_libs = stdenv.lib.makeLibraryPath [
+      zlib libxml2 gnome.gtk atk glib pango ncurses gdk_pixbuf cairo nss
+      nspr gnome3.gconf alsaLib dbus_glib xlibs.libXScrnSaver bzip2 mesa
+];
+  binary = if stdenv.is64bit then "hon-x86_64" else "hon-x86";
+in
+assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
+
+stdenv.mkDerivation rec {
+  name = "HeroesOfNewerth-${version}";
+  version = "3.4.3";
+
+  src = 
+      fetchurl {
+        name = "HoNClient-${version}.sh";
+        url = http://dl.heroesofnewerth.com/HoNClient-3.4.3.sh;
+        sha256 = "ccc6c024fe1e2b35a6a8f0310c33b875e13bec41e9e8b5af8fa371e54347328b";
+      };
+
+  buildInputs = [ makeWrapper unzip ];
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out
+    cd $out
+    # don't know why, but unzip fails with error code 1
+    unzip $src || echo ""
+    mkdir bin
+    patchelf \
+      --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" \
+      --set-rpath ${libPath}:${stdenv.gcc.gcc}/lib${stdenv.lib.optionalString stdenv.is64bit "64"} \
+      $out/data/${binary}
+
+    makeWrapper $out/data/${binary} $out/bin/hon \
+      --prefix "LD_LIBRARY_PATH" : "$out/data:$out/data/libs-x86_64:${ld_libs}"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A multiplayer online battle arena (MOBA) video game";
+    homepage = http://www.heroesofnewerth.com/;
+    license = [ licenses.unfree ];
+    maintainers = [ maintainers.offline ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a70b2e28507..c42f85436405 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10243,6 +10243,8 @@ let
 
   gtypist = callPackage ../games/gtypist { };
 
+  heroesofnewerth = callPackage ../games/heroesofnewerth { };
+
   hexen = callPackage ../games/hexen { };
 
   icbm3d = callPackage ../games/icbm3d { };
