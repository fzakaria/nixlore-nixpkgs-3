From: =?utf-8?q?Katona_L=C3=A1szl=C3=B3?= <muoniurn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jmol: init at 14.25.2
Date: Mon, 20 Nov 2017 22:34:11 +0000
Message-ID: <31876.patch.fe9892dc562b@nixpkgs.nixlore.dev>
In-Reply-To: <31876@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876/commits/fe9892dc562beef4e848cc7290f8aa5bc4df52c7
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/jmol/default.nix        | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/applications/science/chemistry/jmol/default.nix

diff --git a/pkgs/applications/science/chemistry/jmol/default.nix b/pkgs/applications/science/chemistry/jmol/default.nix
new file mode 100644
index 000000000000..15f7ef303a98
--- /dev/null
+++ b/pkgs/applications/science/chemistry/jmol/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, makeDesktopItem, jre }:
+
+with stdenv.lib;
+
+let
+  ver_maj = "14.25";
+  ver_min = "2";
+
+  desktopItem = makeDesktopItem {
+    name = "jmol";
+    exec = "jmol";
+    desktopName = "JMol";
+    genericName = "Molecular Modeler";
+    mimeType = "chemical/x-pdb;chemical/x-mdl-molfile;chemical/x-mol2;chemical/seq-aa-fasta;chemical/seq-na-fasta;chemical/x-xyz;chemical/x-mdl-sdf;";
+    categories = "Graphics;Education;Science;Chemistry;";
+  };
+in
+stdenv.mkDerivation {
+  name = "jmol-${ver_maj}";
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/jmol/files/Jmol/Version%2014.25/Jmol%2014.25.2/Jmol-14.25.2-binary.tar.gz/download";
+    sha256 = "36ba458ecb5b6068ea25c9482d673c78723ceb413a38571f2da3ac6af3cd1e3b";
+    name = "jmol.tar.gz";
+  };
+
+  patchPhase = ''
+    sed -i -e "4s:.*:command=${jre}/bin/java:" -e "10s:.*:jarpath=$out/share/Jmol.jar:" -e "11,21d" jmol
+  '';
+
+  installPhase = ''
+    mkdir $out $out/bin $out/share
+    cp jmol $out/bin
+    cp -r *.jar ${desktopItem}/share/applications $out/share
+  '';
+
+  meta = {
+    description = "A free, open source molecule viewer";
+    homepage = http://jmol.sourceforge.net;
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ mounium ];
+  };
+}
