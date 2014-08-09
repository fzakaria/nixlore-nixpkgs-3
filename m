From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbola font: update to 7.17 (Unicode 7.0)
Date: Sat, 09 Aug 2014 10:39:50 +0000
Message-ID: <3504.patch.79c9be46bfb8@nixpkgs.nixlore.dev>
In-Reply-To: <3504@nixpkgs.nixlore.dev>
References: <3504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3504/commits/79c9be46bfb8cb171c360731dde6c9c41470035a
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/symbola/default.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/data/fonts/symbola/default.nix b/pkgs/data/fonts/symbola/default.nix
index 993a4c4f46d6..cee9a0e0bdc7 100644
--- a/pkgs/data/fonts/symbola/default.nix
+++ b/pkgs/data/fonts/symbola/default.nix
@@ -1,34 +1,34 @@
-{stdenv, fetchurl}:
+{ stdenv, fetchurl
+, unzip                         # issue #3502
+, hinted ? true }:
 
-stdenv.mkDerivation rec {
-  name = "symbola-7.12";
+with stdenv; mkDerivation rec {
+  name = "symbola-7.17";
 
-  ttf = fetchurl {
-    url = "http://users.teilar.gr/~g1951d/Symbola.ttf";
-    sha256 = "7acc058bd4e56cc986b2a46420520f59be402c3565c202b5dcebca7f3bfd8b5a";
+  src = fetchurl {
+    url = "http://users.teilar.gr/~g1951d/Symbola.zip";
+    sha256 = "19q5wcqk1rz8ps7jvvx1rai6x8ais79z71sm8d36hvsk2vr135al";
   };
   docs_pdf = fetchurl {
     url = "http://users.teilar.gr/~g1951d/Symbola.pdf";
     sha256 = "11bb082ba5c2780a6f94a9bcddf4f314a54e2650bb63ce3081d1dc867c5e6843";
   };
-  docs_docx = fetchurl {
-    url = "http://users.teilar.gr/~g1951d/Symbola.docx";
-    sha256 = "4f0ab494e1e5a7aac147aa7bb8b8bdba7278aee2da942a35f995feb9051515b9";
-  };
 
-  phases = [ "installPhase" ];
+  buildInputs = [ unzip ];  # issue #3502
+
+  setSourceRoot = "sourceRoot=./";
 
   installPhase = ''
     mkdir -p $out/share/fonts/truetype
-    cp -v "$ttf" $out/share/fonts/truetype/"${ttf.name}"
+    cp -v "Symbola${lib.optionalString hinted "_hint"}.ttf" "$out/share/fonts/truetype/"
 
     mkdir -p "$out/doc/${name}"
+    cp -v Symbola.{docx,htm} "$out/doc/${name}/"
     cp -v "$docs_pdf" "$out/doc/${name}/${docs_pdf.name}"
-    cp -v "$docs_docx" "$out/doc/${name}/${docs_docx.name}"
   '';
 
   meta = {
-    description = "Basic Latin, Greek, Cyrillic and many Symbol blocks of Unicode...";
+    description = "Basic Latin, Greek, Cyrillic and many Symbol blocks of The Unicode Standard, Version 7.0";
 
     # In lieu of a licence:
     # Fonts in this site are offered free for any use;
