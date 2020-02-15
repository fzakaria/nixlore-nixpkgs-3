From: "Filip Brcic" <brcha@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xerox-phaser-p3250: init at 7-6-09
Date: Sat, 15 Feb 2020 20:40:32 +0000
Message-ID: <80202.patch.7baa4186e3ae@nixpkgs.nixlore.dev>
In-Reply-To: <80202@nixpkgs.nixlore.dev>
References: <80202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202/commits/7baa4186e3ae451b25c0711e5263c24b23e515a5
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added CUPS driver for Xerox Phaser P3250 printer.
---
 .../cups/drivers/xerox/xerox-phaser-p3250.nix | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix

diff --git a/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix b/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix
new file mode 100644
index 000000000000..f431c8445f46
--- /dev/null
+++ b/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix
@@ -0,0 +1,87 @@
+# Tested on linux-x86_64.  Might work on linux-i386.  Probably won't work on anything else.
+
+# To use this driver in NixOS, add it to printing.drivers in configuration.nix.
+# configuration.nix might look like this when you're done:
+# { pkgs, ... }: {
+#   printing = {
+#     enable = true;
+#     drivers = [ pkgs.xerox-phaser-p3250 ];
+#   };
+#   (more stuff)
+# }
+# (This advice was tested on the 15th February, 2020.)
+
+# This nix is loosely based on ../samsung/4.01.17.nix
+
+{ stdenv, fetchurl, cups, libusb }:
+
+let
+  installationPath = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";
+  appendPath = if stdenv.hostPlatform.system == "x86_64-linux" then "64" else "";
+  libPath = stdenv.lib.makeLibraryPath [ cups libusb ] + ":$out/lib:${stdenv.cc.cc.lib}/lib${appendPath}";
+in stdenv.mkDerivation rec {
+  pname = "xerox_phaser_p3250";
+  version = "7-6-09";
+
+  src = fetchurl {
+    url = "http://download.support.xerox.com/pub/drivers/3250/drivers/linux/ar/p3250.tar.gz";
+    sha256 = "63838e4c1487e9efaebbdb6c83d11e4fc9d7598cc985de785e6a98683d32eb2b";
+  };
+
+  dontPatchELF = true;
+  dontStrip = true;
+
+  installPhase = ''
+    cd P3250/Linux/${installationPath}
+    mkdir -p $out/lib/cups/{backend,filter}
+    pushd at_root/usr/lib${appendPath}/cups/backend
+    install -Dm755 mfp $out/lib/cups/backend/
+    popd
+    pushd at_root/usr/lib${appendPath}/cups/filter
+    install -Dm755 pscms rastertosamsung* smfpautoconf $out/lib/cups/filter/
+    install -Dm755 libscmssc.so libscmssf.so $out/lib/
+    popd
+
+    GLOBIGNORE=*.so
+    for exe in $out/lib/cups/**/*; do
+      echo "Patching $exe"
+      patchelf \
+        --set-rpath ${libPath} \
+        --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+        $exe
+    done
+    unset GLOBIGNORE
+
+    install -v at_root/usr/lib${appendPath}/libmfp.so.1.0.1 $out/lib
+    pushd $out/lib
+    ln -s -f libmfp.so.1.0.1 libmfp.so.1
+    ln -s -f libmfp.so.1 libmfp.so
+    popd
+
+    for lib in $out/lib/*.so; do
+      echo "Patching $lib"
+      patchelf \
+        --set-rpath ${libPath} \
+        $lib
+    done
+
+    mkdir -p $out/share/cups/model/xerox
+    pushd ../noarch/at_opt/share/ppd
+    for i in *.ppd; do
+      sed -i $i -e \
+        "s,rastertosamsung,$out/lib/cups/filter/rastertosamsung,g; \
+         s,pscms,$out/lib/cups/filter/pscms,g; \
+         s,smfpautoconf,$out/lib/cups/filter/smfpautoconf,g"
+    done;
+    cp -r ./* $out/share/cups/model/xerox
+    popd
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Xerox's Linux printing driver for Phaser P3250; includes binaries without source code";
+    homepage = http://www.xerox.com/;
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ brcha ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8192f56c1be..71aedb6e4fd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25375,6 +25375,8 @@ in
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
   samsung-unified-linux-driver = res.samsung-unified-linux-driver_4_01_17;
 
+  xerox-phaser-p3250 = callPackage ../misc/cups/drivers/xerox/xerox-phaser-p3250.nix {};
+
   sane-backends = callPackage ../applications/graphics/sane/backends (config.sane or {});
 
   sane-backends-git = callPackage ../applications/graphics/sane/backends/git.nix (config.sane or {});
