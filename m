From: =?utf-8?q?Anders_Th=C3=B8gersen?= <anders@bladre.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rox-filer: init at 2.11
Date: Wed, 10 Aug 2016 21:18:59 +0000
Message-ID: <17650.patch.72e48d4980db@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650/commits/72e48d4980db6cb3f01131a367b7de940cf282dc
X-GitHub-Login: aklt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                     |  1 +
 pkgs/desktops/rox/rox-filer/default.nix | 51 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/desktops/rox/rox-filer/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 7f6c823d68b9..d710cd54ac04 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -24,6 +24,7 @@
   ak = "Alexander Kjeldaas <ak@formalprivacy.com>";
   akaWolf = "Artjom Vejsel <akawolf0@gmail.com>";
   akc = "Anders Claesson <akc@akc.is>";
+  aklt = "Anders Thøgersen <anders@bladre.dk>";
   algorith = "Dries Van Daele <dries_van_daele@telenet.be>";
   all = "Nix Committers <nix-commits@lists.science.uu.nl>";
   ambrop72 = "Ambroz Bizjak <ambrop7@gmail.com>";
diff --git a/pkgs/desktops/rox/rox-filer/default.nix b/pkgs/desktops/rox/rox-filer/default.nix
new file mode 100644
index 000000000000..ec62553b1253
--- /dev/null
+++ b/pkgs/desktops/rox/rox-filer/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchFromGitHub, autoconf, pkgconfig, gtk, libSM, shared_mime_info,
+  libxml2, libxslt, docbook_xml_dtd_412 }:
+
+stdenv.mkDerivation rec {
+  name = "rox-filer-2.11";
+
+  src = fetchFromGitHub {
+    owner = "rox-desktop";
+    repo = "rox-filer";
+    rev = "2b9737f13900d68a2726cab6812f950157345345";
+    sha256 = "0vl4c05fscpkmp7jbxy7r17jgw9rwcl6alcvljfqcc6qkpq2p6ld";
+  };
+
+  buildInputs = [ pkgconfig gtk autoconf libSM libxml2 shared_mime_info ];
+
+  buildPhase = ''
+    ./ROX-Filer/AppRun --compile
+
+    substituteInPlace ROX-Filer/src/Docs/Makefile \
+      --replace xmllint ${libxml2.bin}/bin/xmllint \
+      --replace xsltproc ${libxslt.bin}/bin/xsltproc
+
+    for xmlFile in ROX-Filer/src/Docs/Manual*.xml; do
+      substituteInPlace  "$xmlFile" \
+        --replace "/usr/share/sgml/docbook/dtd/xml/4.1.2/docbookx.dtd" \
+                  "${docbook_xml_dtd_412}/xml/dtd/docbook/docbookx.dtd"
+    done
+
+    (cd ROX-Filer/src/Docs && make)
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/ROX-Filer,share/Choices/MIME-types,share/man/man1}
+    cp -rp ROX-Filer/{Help,Messages,ROX,images} $out/share/ROX-Filer
+    cp -p rox.1 $out/share/man/man1
+    cp -p ROX-Filer/{AppInfo.xml,AppRun,Options.xml,ROX-Filer,Templates.ui,subclasses,style.css,.DirIcon} \
+          $out/share/ROX-Filer
+    cp -p Choices/MIME-types/* $out/share/Choices/MIME-types
+
+    echo '#!/bin/sh' > $out/bin/rox
+    echo "exec $out/share/ROX-Filer/AppRun \"\$@\"" >> $out/bin/rox
+    chmod 755 $out/bin/rox
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A RISC OS-like filer for X, the file manager at the core of the ROX desktop";
+    homepage = http://rox.sourceforge.net/desktop/ROX-Filer;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.aklt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0c95a56c039..b97923a352da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16478,6 +16478,8 @@ in
 
   xrandr-invert-colors = callPackage ../applications/misc/xrandr-invert-colors { };
 
+  rox-filer = callPackage ../desktops/rox/rox-filer { };
+
   ### SCIENCE
 
   ### SCIENCE/GEOMETRY
