From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Clean up nixpkgs/development/libraries/hunspell/dictionaries.nix
Date: Thu, 22 Jan 2015 19:19:52 +0000
Message-ID: <5905.patch.9aecab08acbf@nixpkgs.nixlore.dev>
In-Reply-To: <5905@nixpkgs.nixlore.dev>
References: <5905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5905/commits/9aecab08acbf364825685dc52b945c1bca4f6dd9
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries.nix       | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index cc63a7f4a200..fed8b62abcd8 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -9,12 +9,13 @@ let
       inherit src;
       version = "0.7";
       name = "hunspell-dict-${shortName}-rediris-${version}";
-      meta = {
+      meta = with stdenv.lib; {
         description = "Hunspell dictionary for ${shortDescription} from RedIRIS";
-        platforms = stdenv.lib.platforms.all;
         homepage = https://forja.rediris.es/projects/rla-es/;
-        license = with stdenv.lib.licenses; [ gpl3 lgpl3 mpl11 ];
+        license = with licenses; [ gpl3 lgpl3 mpl11 ];
+        platforms = platforms.all;
       };
+      maintainers = [ stdenv.lib.maintainers.renzo ];
       buildInputs = [ unzip ];
       phases = "unpackPhase installPhase";
       unpackCmd = "unzip $src README.txt ${dictFileName}.dic ${dictFileName}.aff";
@@ -39,13 +40,14 @@ let
     stdenv.mkDerivation rec {
       version = "5.2";
       name = "hunspell-dict-${shortName}-dicollecte-${version}";
-      meta = {
+      meta = with stdenv.lib; {
         inherit longDescription;
         description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
-        platforms = stdenv.lib.platforms.all;
         homepage = http://www.dicollecte.org/home.php?prj=fr;
-        license = stdenv.lib.licenses.mpl20;
+        license = licenses.mpl20;
+        platforms = platforms.all;
       };
+      maintainers = [ stdenv.lib.maintainers.renzo ];
       src = fetchurl {
          url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${version}.zip";
          sha256 = "c5863f7592a8c4defe8b4ed2b3b45f6f10ef265d34ae9881c1f3bbb3b80bdd02";
@@ -336,12 +338,13 @@ in {
         url = mirror://sourceforge/linguistico/italiano_2_4_2007_09_01.zip;
         md5 = "e7fbd9e2dfb25ea3288cdb918e1e1260";
       };
-      meta = {
+      meta = with stdenv.lib; {
         description = "Hunspell dictionary for 'Italian (Italy)' from Linguistico";
-        platforms = stdenv.lib.platforms.all;
         homepage = http://sourceforge.net/projects/linguistico/;
-        license = stdenv.lib.licenses.gpl3;
+        license = licenses.gpl3;
+        platforms = platforms.all;
       };
+      maintainers = [ stdenv.lib.maintainers.renzo ];
       buildInputs = [ unzip ];
       phases = "unpackPhase patchPhase installPhase";
       unpackCmd = "unzip $src it_IT_README.txt it_IT.dic it_IT.aff";
