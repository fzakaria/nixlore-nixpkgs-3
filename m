From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Adding dispcalgui. one GUI for colorhug
Date: Fri, 20 Sep 2013 20:04:49 +0000
Message-ID: <996.patch.450d28cbc867@nixpkgs.nixlore.dev>
In-Reply-To: <996@nixpkgs.nixlore.dev>
References: <996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/996/commits/450d28cbc867d9b4b21fc1a18c298b270b32225c
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/dispcalgui/default.nix | 55 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/graphics/dispcalgui/default.nix

diff --git a/pkgs/tools/graphics/dispcalgui/default.nix b/pkgs/tools/graphics/dispcalgui/default.nix
new file mode 100644
index 000000000000..4c60dac8953c
--- /dev/null
+++ b/pkgs/tools/graphics/dispcalgui/default.nix
@@ -0,0 +1,55 @@
+{stdenv, fetchurl, fetchsvn, pythonPackages, xorg, pkgconfig, makeWrapper, argyllcms}:
+
+pythonPackages.buildPythonPackage {
+
+  # REGION AUTO UPDATE: { name="dispcalgui"; type="svn"; url="svn://svn.code.sf.net/p/dispcalgui/code/trunk"; }
+  src = (fetchurl { url = "http://mawercer.de/~nix/repos/dispcalgui-svn-1425.tar.bz2"; sha256 = "9e07c59c9d6bc6162eddad44bd5c6241ea46136e48683183d57d8cc00ee78d87"; });
+  name = "dispcalgui-svn-1425";
+  # END
+
+  # name = "dispcal-gui";
+  # src = fetchsvn {
+  #   url = "svn://svn.code.sf.net/p/dispcalgui/code/trunk";
+  #   rev = "HEAD";
+  #   sha256 = "1ky6iq2mddlz5bav9py45fcjmmh1d52sgk8974b2pngjm5ryamrp";
+  # };
+
+  doCheck = false;
+
+  preConfigure = ''
+    mkdir home
+    export HOME=`pwd`/home
+    sed -i 's@X11/extensions/dpms.h@xcb/dpms.h@' dispcalGUI/RealDisplaySizeMM.c
+    sed -i "s@/etc/udev/rules.d@$out/etc/udev/rules.d@" setup.py dispcalGUI/setup.py
+
+    # make it always look for argyllcms binaries in the argyllcms/bin store path
+    sed -i 's@""" Find a single Argyll utility. Return the full path. """@return "'${argyllcms}'/bin/%s" % name@' dispcalGUI/worker.py
+  '';
+
+  buildInputs = [
+    pkgconfig
+    xorg.libX11
+    xorg.libXxf86vm
+    xorg.libxcb
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+
+    makeWrapper
+    pythonPackages.numpy
+    pythonPackages.wxPython
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/dispcalGUI \
+      --prefix PYTHONPATH ":" $PYTHONPATH
+  '';
+
+  meta = {
+    description = "Open Source Display Calibration and Characterization powered by Argyll CMS";
+    homepage = http://dispcalgui.hoech.net/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [stdenv.lib.maintainers.marcweber];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2db066ac23db..ac54067cc22e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3473,6 +3473,8 @@ let
 
   ddd = callPackage ../development/tools/misc/ddd { };
 
+  dispcalgui = callPackage ../tools/graphics/dispcalgui { };
+
   distcc = callPackage ../development/tools/misc/distcc { };
 
   # distccWrapper: wrapper that works as gcc or g++
