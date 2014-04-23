From: =?utf-8?q?Chadda=C3=AF_Fouch=C3=A9?= <chaddai.fouche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Creation of a new package for texstudio, an editor for LaTeX documents
Date: Wed, 23 Apr 2014 11:44:40 +0000
Message-ID: <2357.patch.89595fbcea79@nixpkgs.nixlore.dev>
In-Reply-To: <2357@nixpkgs.nixlore.dev>
References: <2357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2357/commits/89595fbcea79af385fea634db504827bb0121508
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/texstudio/default.nix             | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/editors/texstudio/default.nix

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
new file mode 100644
index 000000000000..2a2d25ab3f71
--- /dev/null
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, qt, popplerQt4, phonon }:
+
+stdenv.mkDerivation rec {
+  pname = "texstudio";
+  version = "2.7.0";
+  name = "${pname}-${version}";
+  altname="Texstudio";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/texstudio/${altname} ${version}/${name}.tar.gz";
+    sha1 = "0a5960689f2f9daef93391b96321ccc8c2e94c38";
+  };
+
+  buildInputs = [ qt popplerQt4 phonon ];
+
+  preConfigure = "qmake -r PREFIX=$out";
+
+  meta = with stdenv.lib; {
+    description = "Fork of TeXMaker, this editor is a full fledged IDE for LaTeX editing with completion, structure viewer, preview and support of any compilation chain.";
+    homepage = "http://texstudio.sourceforge.net/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48341b9a89da..b63567029eab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2059,6 +2059,8 @@ let
 
   texmaker = callPackage ../applications/editors/texmaker { };
 
+  texstudio = callPackage ../applications/editors/texstudio { qt = qt4; };
+
   tiled-qt = callPackage ../applications/editors/tiled-qt { qt = qt4; };
 
   tinc = callPackage ../tools/networking/tinc { };
