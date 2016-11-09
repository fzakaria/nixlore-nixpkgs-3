From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shashlik: init at 0.9.3
Date: Wed, 09 Nov 2016 17:04:48 +0000
Message-ID: <20278.patch.878ba7d75c5e@nixpkgs.nixlore.dev>
In-Reply-To: <20278@nixpkgs.nixlore.dev>
References: <20278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20278/commits/878ba7d75c5e271271256311e888a122f1cc70e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/shashlik/default.nix | 60 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/misc/emulators/shashlik/default.nix

diff --git a/pkgs/misc/emulators/shashlik/default.nix b/pkgs/misc/emulators/shashlik/default.nix
new file mode 100644
index 000000000000..1328cc9ed216
--- /dev/null
+++ b/pkgs/misc/emulators/shashlik/default.nix
@@ -0,0 +1,60 @@
+{ stdenv, fetchurl, dpkg, makeWrapper, python3, coreutils, stdenv_32bit, pkgsi686Linux
+, file, glxinfo, xorg, xkeyboardconfig, kde4, mesa, alsaLib, zlib, libpulseaudio, dbus }:
+
+let
+  version = "0.9.3";
+
+in stdenv.mkDerivation rec {
+  name = "shashlik-${version}";
+  src = fetchurl {
+    url = "http://static.davidedmundson.co.uk/shashlik/shashlik_${version}.deb";
+    sha256 = "a0a9daaeea0436ec8bd90b97112694974f7cf121d5a54083244488ff2d86dbaa";
+  };
+
+  buildInputs = [ dpkg makeWrapper python3 ];
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";
+
+  installPhase = ''
+    cd opt/shashlik
+
+    # in all text files replace hardcoded path
+    for i in `find . -type f -exec grep -Iq /opt/shashlik {} \; -and -print`
+    do
+      substituteInPlace $i --replace /opt/shashlik $out/opt/shashlik
+    done
+    sed -i -e "s|/bin/ls|${coreutils}/bin/ls|" bin/ddms
+
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" bin/emulator64-x86
+    for i in aapt adb
+    do
+      patchelf --set-interpreter ${stdenv_32bit.cc.libc.out}/lib/32/ld-linux.so.2 bin/$i
+    done
+    patchelf --set-rpath "$out/opt/shashlik/lib:${stdenv.lib.makeLibraryPath [ pkgsi686Linux.zlib ]}" bin/aapt
+
+    patchShebangs .
+
+    mkdir -p $out/bin $out/opt/shashlik
+    cp -r * $out/opt/shashlik
+    ln -s $out/opt/shashlik/bin/shashlik-* $out/bin
+
+    wrapProgram $out/opt/shashlik/bin/emulator64-x86 \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ file glxinfo ]} \
+      --suffix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath (with xorg; [ stdenv.cc.cc libX11 libxcb libXau libXdmcp libXext mesa alsaLib zlib libpulseaudio dbus.lib ])} \
+      --suffix QT_XKB_CONFIG_ROOT : ${xkeyboardconfig}/share/X11/xkb
+    # kdialog dependency
+    wrapProgram $out/opt/shashlik/bin/shashlik-install \
+      --prefix PATH : ${kde4.kde_baseapps}/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Runs Android applications on a standard Linux desktop";
+    homepage = http://www.shashlik.io/;
+    license = licenses.free;
+    maintainers = [ stdenv.lib.maintainers.gnidorah ];
+    platforms = ["x86_64-linux"];
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92bd700f9661..35002b9a4402 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14425,6 +14425,8 @@ in
     gtk = gtk3;
   };
 
+  shashlik = callPackage ../misc/emulators/shashlik { };
+
   shfmt = callPackage ../tools/text/shfmt { };
 
   shutter = callPackage ../applications/graphics/shutter { };
