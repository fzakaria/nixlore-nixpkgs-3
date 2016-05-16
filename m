From: "Sebastian Schwarz" <seschwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hunspell-dict-de-any-igerman98: init at 20160407
Date: Mon, 16 May 2016 21:31:32 +0000
Message-ID: <15507.patch.2cef74a5ae79@nixpkgs.nixlore.dev>
In-Reply-To: <15507@nixpkgs.nixlore.dev>
References: <15507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15507/commits/2cef74a5ae79a23a41a86aab875d5b6c2110073b
X-GitHub-Login: seschwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries.nix       | 47 ++++++++++++++++++-
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 0189ecda77ff..ef93c69775c2 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -1,6 +1,6 @@
 /* hunspell dictionaries */
 
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchurl, gnused, hunspell, ispell, perl, unzip }:
 
 with stdenv.lib;
 
@@ -9,10 +9,11 @@ let
   mkDict =
   { name, src, meta, readmeFile, dictFileName, ... }:
   let
+    isEnglish = hasSuffix "en_" dictFileName;
     isFrench = hasSuffix "fr_" dictFileName;
+    isGerman = hasSuffix "de_" dictFileName;
     isItaly = hasSuffix "it_" dictFileName;
     isSpanish = hasSuffix "es_" dictFileName;
-    isEnglish = hasSuffix "en_" dictFileName;
   in
   stdenv.mkDerivation rec {
     inherit name src meta;
@@ -408,6 +409,48 @@ in {
     '';
   };
 
+  /* GERMAN */
+
+  de-any = stdenv.mkDerivation rec {
+    name = "hunspell-dict-de-any-igerman98-${version}";
+    version = "20160407";
+
+    src = fetchurl {
+      url = "https://www.j3e.de/ispell/igerman98/dict/igerman98-${version}.tar.bz2";
+      sha256 = "18vn2n2dxc3sga79ha1a5swhhhyb6vgaazx4xa1kiml123d5hq3p";
+    };
+
+    buildInputs = [ gnused hunspell ispell perl ];
+
+    patchPhase = ''
+      find bin -type f | while IFS= read -r file
+      do
+        substituteInPlace "$file" \
+          --replace /usr/bin/perl "${perl}/bin/perl" \
+          --replace /bin/sed "${gnused}/bin/sed"
+      done
+    '';
+
+    buildFlags = [ "hunspell-all" ];
+
+    installPhase = ''
+      install -dm755 -- "$out/share/myspell/dicts"
+      for file in de_{AT,CH,DE}.{aff,dic}
+      do
+        install -Dm644 -- "hunspell/$file" "$out/share/hunspell/$file"
+        ln -s -- "$out/share/hunspell/$file" "$out/share/myspell/dicts"
+      done
+      install -Dm644 Documentation/README $out/share/doc/${name}.txt
+    '';
+
+    meta = with stdenv.lib; {
+      description = "Hunspell dictionary for German (Austria, Germany, Switzerland) from igerman98";
+      license = with licenses; [ gpl2 gpl3 ];
+      homepage = https://www.j3e.de/ispell/igerman98/;
+      platforms = platforms.all;
+    };
+  };
+
   /* ITALIAN */
 
   it-it =  mkLinguistico rec {
