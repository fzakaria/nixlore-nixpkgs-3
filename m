From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roccat-tools: init at 3.7.1
Date: Thu, 14 Jan 2016 12:11:37 +0000
Message-ID: <12382.patch.169bdc4e76db@nixpkgs.nixlore.dev>
In-Reply-To: <12382@nixpkgs.nixlore.dev>
References: <12382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12382/commits/169bdc4e76dbe0905c573de85e7e80c8876f09c4
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Created a new expression for roccat-tools
- The software provides access to features found
on roccat.org peripheral devices; such as mice
and keyboards.
- The software was tested using a ROCCAT® KONE PURE MILITARY
wired usb mouse :
roccat.org/en-GB/Products/Gaming-Mice/Kone-Pure-Series/Kone-Pure-Military/
and successfully changes the device's settings.
- roccat-tools allows the user to configure the following ROCCAT®
products :

ROCCAT® Arvo
ROCCAT® Kone
ROCCAT® Kone Pure Military
ROCCAT® Kone XTD
ROCCAT® Kone XTD Optical
ROCCAT® Nyth
ROCCAT® Ryos TKL
ROCCAT® Ryos MK
ROCCAT® Isku
ROCCAT® Kone Plus
ROCCAT® Kone Pure
ROCCAT® Kone Pure Optical
ROCCAT® Kova Plus
ROCCAT® Pyra
ROCCAT® Savu
ROCCAT® Isku FX
ROCCAT® Lua
ROCCAT® Tyon

The project http://sourceforge.net/projects/roccat/
is not supported by ROCCAT® but roccat did provide
the developer with peripherals in order encourage
and ease his development of the software.

A roccat module also exists in the Linux® kernel
and was developed by the author of roccat-tools.

As a side note I will mention that the ROCCAT® device which
was tested is a very high quality product and I encourage
anyone who is in the market for a new mouse to consider
one due their positive attitude towards Linux® users
and sponsorship of e-sports.
---
 .../linux/roccat-tools/default.nix            | 130 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/os-specific/linux/roccat-tools/default.nix

diff --git a/pkgs/os-specific/linux/roccat-tools/default.nix b/pkgs/os-specific/linux/roccat-tools/default.nix
new file mode 100644
index 000000000000..52093dc9a286
--- /dev/null
+++ b/pkgs/os-specific/linux/roccat-tools/default.nix
@@ -0,0 +1,130 @@
+{ stdenv, fetchurl, cmake, dbus, glib, libcanberra, atk, cairo, gdk_pixbuf, gtk2, pango, libnotify, libgudev, xorg, sqlite, gegl, dbus_glib, gettext, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  version = "3.7.1";
+  name = "roccat-tools-${version}";
+  src = fetchurl {
+    url = "mirror://sourceforge/libgaminggear/libgaminggear-0.11.2.tar.bz2";
+    sha256 = "99abcb627242aa96b597ed831fd1e6df1e8a3958fbaf6cc8e8fdf04d62570d0e";
+  };
+
+  toolsSrc = fetchurl {
+    url = "mirror://sourceforge/roccat/${name}.tar.bz2";
+    sha256 = "b816eab240e8afc8f3fa5509ca523aab04994606cd6d6beb8dbf8a65dd25daca";
+  };
+
+  dontUseCmakeBuildDir=true;
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [ stdenv cmake dbus glib libcanberra atk cairo gdk_pixbuf gtk2 pango libnotify libgudev xorg.libX11 xorg.libpthreadstubs xorg.libXdmcp xorg.libxshmfence sqlite gegl dbus_glib gettext pkgconfig ];
+
+  config1 = [
+    "-DINSTALL_LIBDIR=lib"
+    "-DINSTALL_CMAKE_MODULESDIR=usr/share/cmake/Modules"
+    "-DINSTALL_PKGCONFIGDIR=usr/share/pkgconfig"
+    "-DWITH_UHID=TRUE"
+    "-DWITH_DOC=FALSE"
+    "-DGFX_PLUGIN_DIR=lib/gaminggear_plugins"
+    "-DCMAKE_MODULE_PATH=usr/share/cmake/Modules"
+  ];
+
+  config2 = [
+    "-DDEVICES=arvo;isku;iskufx;koneplus;konepure;konepuremilitary;konepureoptical;konextd;konextdoptical;kovaplus;lua;nyth;pyra;ryosmk;ryostkl;savu;tyon;kone"
+  ];
+
+  # We build both libgaminggear and roccat-tools in one derivation because roccat-tools writes into libgaminggear's plugin directory. Tricky.
+
+  builder = builtins.toFile "builder.sh"
+    ''
+	export PKG_CONFIG_PATH="$PKG_CONFIG_PATH:$out/usr/share/pkgconfig"
+      # First build libgaminggear.
+      (
+        source $stdenv/setup
+        cmakeFlags=$config1
+	postInstall () {
+	      mkdir -p "$out/etc/udev/rules.d/"
+	      mkdir -p "$out/etc/modules-load.d/"
+	      echo "KERNEL==\"uhid\", GROUP=\"uinput-users\", MODE=\"0660\"" > $out/etc/udev/rules.d/55-uinput.rules
+	      echo "uhid" > $out/etc/modules-load.d/uinput.conf
+	      # The module could do with a reload after adding udev rules
+	      # modprobe uinput
+	}
+
+        genericBuild
+
+      )
+      # Build roccat-tools.
+      (
+        nativeBuildInputs="$out $nativeBuildInputs" # to find libgaminggear
+        source $stdenv/setup
+        src=$toolsSrc
+        mkdir -p $out/etc/xdg/autostart
+        cmakeFlags="$config2 -DGAMINGGEAR0_INCLUDE_DIR=$out/include/gaminggear-0 -DLIBDIR=$out/lib -DUDEVDIR=$out/etc/udev/rules.d -DCMAKE_MODULE_PATH=$out/usr/share/cmake/Modules"
+        preInstall () {
+	      substituteInPlace "roccateventhandler/CMakeLists.txt" --replace '/etc/xdg/autostart' "$out/etc/xdg/autostart"
+	}
+        postInstall () {
+	    # For some unknown as yet reason, these applications segfault on start if not run as super user.
+	    substituteInPlace $out/share/applications/roccatarvoconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkoneconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkonepuremilitaryconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkonextdopticalconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatnythconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatryostklconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatiskuconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkoneplusconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkonepureopticalconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkovaplusconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatpyraconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatsavuconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatiskufxconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkonepureconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatkonextdconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatluaconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatryosmkconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccattyonconfig.desktop --replace "Exec=" "Exec=su -c "
+	    substituteInPlace $out/share/applications/roccatarvoconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkoneconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkonepuremilitaryconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkonextdopticalconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatnythconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatryostklconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatiskuconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkoneplusconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkonepureopticalconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkovaplusconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatpyraconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatsavuconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatiskufxconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkonepureconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatkonextdconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatluaconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccatryosmkconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    substituteInPlace $out/share/applications/roccattyonconfig.desktop --replace "Terminal=false" "Terminal=true"
+	    touch --no-create /usr/share/icons/hicolor
+	    # gtk-update-icon-cache -q /usr/share/icons/hicolor
+	    # Don't need to do the below because for now we run the
+	    # application using pkexec
+	    # groupadd --force --system roccat
+	    # mkdir --parents /var/lib/roccat
+	    # chown root:roccat /var/lib/roccat
+	    # chmod 2770 /var/lib/roccat
+	    # udevadm control --reload-rules
+	}
+
+        genericBuild
+
+      )
+    '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Roccat hardware support for Linux";
+    homepage = http://sourceforge.net/projects/roccat/;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.heydojo ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f009f818e9f4..60a5ba78ad3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9957,6 +9957,8 @@ let
 
   openiscsi = callPackage ../os-specific/linux/open-iscsi { };
 
+  roccat-tools = callPackage ../os-specific/linux/roccat-tools { };
+
   tgt = callPackage ../tools/networking/tgt { };
 
   # -- Linux kernel expressions ------------------------------------------------
