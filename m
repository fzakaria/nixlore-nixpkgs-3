From: =?utf-8?q?Chadda=C3=AF_Fouch=C3=A9?= <chaddai.fouche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add the necessary preConfigure so that TeXstudio compile (find poppler-qt4.h)
Date: Wed, 23 Apr 2014 11:44:41 +0000
Message-ID: <2357.patch.ed3a809a3dab@nixpkgs.nixlore.dev>
In-Reply-To: <2357@nixpkgs.nixlore.dev>
References: <2357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2357/commits/ed3a809a3dab44585c5c78a2a6f78776427fcacc
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texstudio/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 2a2d25ab3f71..20e8e4bba3e7 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, qt, popplerQt4, phonon }:
+{ stdenv, fetchurl, qt, popplerQt4, zlib}:
 
 stdenv.mkDerivation rec {
   pname = "texstudio";
@@ -7,13 +7,16 @@ stdenv.mkDerivation rec {
   altname="Texstudio";
 
   src = fetchurl {
-    url = "mirror://sourceforge/texstudio/${altname} ${version}/${name}.tar.gz";
-    sha1 = "0a5960689f2f9daef93391b96321ccc8c2e94c38";
+    url = "mirror://sourceforge/texstudio/${name}.tar.gz";
+    sha256 = "167d78nfk265jjvl129nr70v8ladb2rav2qyhw7ngr6m54gak831";
   };
 
-  buildInputs = [ qt popplerQt4 phonon ];
+  buildInputs = [ qt popplerQt4 zlib ];
 
-  preConfigure = "qmake -r PREFIX=$out";
+  preConfigure = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$(echo ${popplerQt4}/include/poppler/qt4) "
+    qmake PREFIX=$out texstudio.pro
+  '';
 
   meta = with stdenv.lib; {
     description = "Fork of TeXMaker, this editor is a full fledged IDE for LaTeX editing with completion, structure viewer, preview and support of any compilation chain.";
