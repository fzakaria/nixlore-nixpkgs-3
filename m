From: "Tmplt" <tmplt@dragons.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packettracer: init at 7.1.1
Date: Sun, 01 Apr 2018 18:04:59 +0000
Message-ID: <38305.patch.9313f19fc992@nixpkgs.nixlore.dev>
In-Reply-To: <38305@nixpkgs.nixlore.dev>
References: <38305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38305/commits/9313f19fc9926a7448ff1f7aab38638be2201939
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../applications/misc/packettracer/builder.sh | 56 +++++++++++++++++++
 .../misc/packettracer/default.nix             | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 119 insertions(+)
 create mode 100644 pkgs/applications/misc/packettracer/builder.sh
 create mode 100644 pkgs/applications/misc/packettracer/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff567e6ca0d5..a777b1e1a4b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3601,6 +3601,11 @@
     github = "titanous";
     name = "Jonathan Rudenberg";
   };
+  tmplt = {
+    email = "tmplt@dragons.rocks";
+    github = "tmplt";
+    name = "Viktor";
+  };
   tnias = {
     email = "phil@grmr.de";
     github = "tnias";
diff --git a/pkgs/applications/misc/packettracer/builder.sh b/pkgs/applications/misc/packettracer/builder.sh
new file mode 100644
index 000000000000..166a93eeef40
--- /dev/null
+++ b/pkgs/applications/misc/packettracer/builder.sh
@@ -0,0 +1,56 @@
+# Adapted from <https://aur.archlinux.org/packages/packettracer/>
+
+source $stdenv/setup
+
+p=$out/opt/packettracer
+mkdir -p $p
+
+# XXX: when extracting some files we apparently lack permission? Why?
+echo "unpacking $src..."
+tar xvfa $src --directory $p > /dev/null || echo "some files could not be extracted, continuing..."
+
+# Mime Info for PKA, PKT, PKZ
+install -D -m644 "$p/bin/Cisco-pka.xml" "$out/usr/share/mime/packages/Ciso-pka.xml"
+install -D -m644 "$p/bin/Cisco-pkt.xml" "$out/usr/share/mime/packages/Ciso-pkt.xml"
+install -D -m644 "$p/bin/Cisco-pkz.xml" "$out/usr/share/mime/packages/Ciso-pkz.xml"
+
+# Install Mimetype Icons
+install -D -m644 "$p/art/pka.png" "$out/usr/share/icons/hicolor/48x48/mimetypes/application-x-pka.png"
+install -D -m644 "$p/art/pkt.png" "$out/usr/share/icons/hicolor/48x48/mimetypes/application-x-pkt.png"
+install -D -m644 "$p/art/pkz.png" "$out/usr/share/icons/hicolor/48x48/mimetypes/application-x-pkz.png"
+
+# EULA
+install -D -m644 "$p/eula.txt" "$out/usr/share/licenses/packettracer/eula.txt"
+
+# Add environment variable
+mkdir -p "$out/etc/profile.d"
+echo "export PT_HOME=$p" > "$out/etc/profile.d/packettracer.sh"
+
+# Remove unused files
+rm -r $p/lib $p/install
+
+# Patch binaries
+_patchelf() {
+    patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${libPath}" \
+        $1
+}
+
+echo "patching binaries..."
+_patchelf $p/bin/PacketTracer7
+_patchelf $p/bin/linguist
+_patchelf $p/bin/meta
+_patchelf $p/extensions/meta
+# _patchelf $p/extensions/upnp/upnp # verified with hash?
+
+# Symlink to /bin
+mkdir -p "$out/bin"
+ln -s "$p/bin/PacketTracer7" "$out/bin/PacketTracer7"
+ln -s "$p/bin/linguist" "$out/bin/linguist"
+ln -s "$p/bin/meta" "$out/bin/meta"
+
+# Install desktop file
+install -D -m644 "$p/bin/Cisco-PacketTracer.desktop" "$out/usr/share/applications/Cisco-PacketTracer.desktop"
+sed "s#/opt/pt/#$out/#g" -i "$out/usr/share/applications/Cisco-PacketTracer.desktop"
+rm "$p/bin/Cisco-PacketTracer.desktop"
diff --git a/pkgs/applications/misc/packettracer/default.nix b/pkgs/applications/misc/packettracer/default.nix
new file mode 100644
index 000000000000..0cfc55c5460a
--- /dev/null
+++ b/pkgs/applications/misc/packettracer/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, requireFile, lib
+, openssl, qt56, xlibs, fontconfig, freetype, libpng12, zlib, glib }:
+
+stdenv.mkDerivation rec {
+  name = "packettracer-${version}";
+  version = "7.1.1";
+
+  src = requireFile {
+    name = "Packet_Tracer_${version}_for_Linux_64_bit.tar";
+    url = "http://www.netacad.com/about-networking-academy/packet-tracer";
+    sha256 = "8ee064c92f2465fd79017397750f4d12c212c591d8feb1d198863e992613b3b7";
+    message = ''
+      This nix expression required that Packet_Tracer_${version}_for_Linux_64_bit.tar is already part of the store.
+      Download it from http://www.netacad.com/about-networking-academy/packet-tracer and add it to the nix store with:
+
+          nix-store --add-fixed sha256 Packet_Tracer_${version}_for_Linux_64_bit.tar
+
+      This can't be done automatically because you need to create an account on
+      their website and agree to their license terms before you can download it.
+    '';
+  };
+
+  builder = ./builder.sh;
+
+  libPath = stdenv.lib.makeLibraryPath [
+    # Dependencies for bin/{PacketTracer7,linguist}
+    stdenv.cc.cc
+    openssl
+    qt56.full
+
+    # Dependencies for bin/meta
+    xlibs.libX11
+    xlibs.libXi
+    xlibs.libxcb
+    xlibs.xcbutilrenderutil
+    xlibs.xcbutilimage
+    xlibs.xcbutilwm
+    xlibs.xcbutilkeysyms
+    fontconfig
+    freetype
+    libpng12
+    zlib
+    # depends on libicui18n.so.52, replace with whatever icu59 has?
+    # depends on libicuuc.so.52, but no lib for it is found
+    glib
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = http://www.netacad.com/about-networking-academy/packet-tracer/;
+    description = "Network simulation and visualization tool from Cisco";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.tmplt ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ecddc7f13c..e8825b82c66b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2758,6 +2758,8 @@ with pkgs;
 
   partimage = callPackage ../tools/backup/partimage { };
 
+  packettracer = callPackage ../applications/misc/packettracer { };
+
   pgf_graphics = callPackage ../tools/graphics/pgf { };
 
   pgjwt = callPackage ../servers/sql/postgresql/pgjwt {};
