From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adding displaycal
Date: Sat, 04 Mar 2017 18:20:07 +0000
Message-ID: <23496.patch.0968c10d5cfe@nixpkgs.nixlore.dev>
In-Reply-To: <23496@nixpkgs.nixlore.dev>
References: <23496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23496/commits/0968c10d5cfe120f0137b4b0d2523ca69646b7b3
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0908484325b..be126d3340c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -212,6 +212,61 @@ in {
     };
   };
 
+  displaycal = buildPythonPackage {
+
+    name = "displaycal-3.2.4.0";
+
+    enableParallelBuilding = true;
+
+    src = pkgs.fetchurl {
+      url = mirror://sourceforge.net/displaycal/release/3.2.4.0/DisplayCAL-3.2.4.0.tar.gz;
+      sha256 = "0swkhv338d1kmfxyf30zzdjs5xpbha40pg2zysiipcbasc0xhlb8";
+    };
+
+    propagatedBuildInputs = [
+      pkgs.xorg.libXext
+      pkgs.xorg.libXxf86vm
+      pkgs.xorg.libX11
+      pkgs.xorg.libXrandr
+      pkgs.xlibs.libXinerama
+      pkgs.argyllcms
+      self.wxPython
+      self.numpy
+    ];
+
+    buildInputs = [
+      pkgs.pkgconfig
+    ];
+
+    preConfigure = ''
+      mkdir dist
+      cp {misc,dist}/DisplayCAL.appdata.xml
+      mkdir -p $out
+      ln -s $out/share/DisplayCAL $out/Resources
+    '';
+
+    # no idea why it looks there - symlink .json lang (everything)
+    postInstall = ''
+      for x in $out/share/DisplayCAL/*; do
+        ln -s $x $out/lib/python2.7/site-packages/DisplayCAL
+      done
+
+      for prog in "$out/bin/"*; do
+        wrapProgram "$prog" \
+          --prefix PYTHONPATH : "$PYTHONPATH" \
+          --prefix PATH : ${pkgs.argyllcms}/bin
+      done
+    '';
+
+    meta = {
+      description = "Display Calibration and Characterization powered by Argyll CMS";
+      homepage = http://displaycal.net/;
+      license = stdenv.lib.licenses.gpl3;
+      maintainers = [stdenv.lib.maintainers.marcweber];
+      platforms = stdenv.lib.platforms.linux;
+    };
+  };
+
   emcee = buildPythonPackage {
     name = "emcee-2.1.0";
     src = pkgs.fetchurl {
