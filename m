From: =?utf-8?q?R=C3=BCdiger_Sonderfeld?= <ruediger@c-plusplus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbola: Update to 7.17.
Date: Tue, 19 Aug 2014 12:26:58 +0000
Message-ID: <3674.patch.8cca2b9430ab@nixpkgs.nixlore.dev>
In-Reply-To: <3674@nixpkgs.nixlore.dev>
References: <3674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3674/commits/8cca2b9430ab359c9e415cb4bf0be1f24811e987
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old build no longer works because
http://users.teilar.gr/~g1951d/Symbola.ttf is now 404.
---
 pkgs/data/fonts/symbola/default.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/data/fonts/symbola/default.nix b/pkgs/data/fonts/symbola/default.nix
index 993a4c4f46d6..3dc1a07da1aa 100644
--- a/pkgs/data/fonts/symbola/default.nix
+++ b/pkgs/data/fonts/symbola/default.nix
@@ -1,30 +1,32 @@
-{stdenv, fetchurl}:
+{stdenv, fetchurl, unzip}:
 
 stdenv.mkDerivation rec {
-  name = "symbola-7.12";
+  name = "symbola-7.17";
+  buildInputs = [unzip];
 
-  ttf = fetchurl {
-    url = "http://users.teilar.gr/~g1951d/Symbola.ttf";
-    sha256 = "7acc058bd4e56cc986b2a46420520f59be402c3565c202b5dcebca7f3bfd8b5a";
+  src = fetchurl {
+    url = "http://users.teilar.gr/~g1951d/Symbola.zip";
+    sha256 = "549511f216536f6846435587f3d3d151a16ea2caa1ef2d8fbee8e73031e305a7";
   };
   docs_pdf = fetchurl {
     url = "http://users.teilar.gr/~g1951d/Symbola.pdf";
-    sha256 = "11bb082ba5c2780a6f94a9bcddf4f314a54e2650bb63ce3081d1dc867c5e6843";
-  };
-  docs_docx = fetchurl {
-    url = "http://users.teilar.gr/~g1951d/Symbola.docx";
-    sha256 = "4f0ab494e1e5a7aac147aa7bb8b8bdba7278aee2da942a35f995feb9051515b9";
+    sha256 = "7728bae6543f3e1fe2aa57ea32aab8619033792013d5b22db996dc7005100286";
   };
 
-  phases = [ "installPhase" ];
+  phases = [ "unpackPhase" "installPhase" ];
+
+  unpackPhase = ''
+    unzip "$src"
+  '';
 
   installPhase = ''
     mkdir -p $out/share/fonts/truetype
-    cp -v "$ttf" $out/share/fonts/truetype/"${ttf.name}"
+    cp -v *.ttf $out/share/fonts/truetype
 
     mkdir -p "$out/doc/${name}"
     cp -v "$docs_pdf" "$out/doc/${name}/${docs_pdf.name}"
-    cp -v "$docs_docx" "$out/doc/${name}/${docs_docx.name}"
+    cp -v *.docx "$out/doc/${name}"
+    cp -v *.htm "$out/doc/${name}"
   '';
 
   meta = {
