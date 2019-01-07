From: "KireevArtur" <kireev.artur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Russian dictionary added
Date: Mon, 07 Jan 2019 14:22:18 +0000
Message-ID: <53564.patch.d4479fae86ac@nixpkgs.nixlore.dev>
In-Reply-To: <53564@nixpkgs.nixlore.dev>
References: <53564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53564/commits/d4479fae86ac2638f06f439defecf73c3395a17a
X-GitHub-Login: kaven96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries.nix       | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 9f0a6c34512f..7338419513ca 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -250,6 +250,41 @@ let
       };
     };
 
+  mkDictFromBB =
+    { shortName, shortDescription, dictFileName }:
+    stdenv.mkDerivation rec {
+      name = "hunspell-dict-${shortName}-BB-${version}";
+      version = "20131101";
+      folderName = "ru_RU_UTF-8_${version}";
+
+      src = fetchurl {
+        url = "https://bitbucket.org/Shaman_Alex/russian-dictionary-hunspell/downloads/ru_RU_UTF-8_${version}.zip";
+        sha256 = "024lm9cmdd69vzb5qjjkm9v0cy9v7xv3f0c1lkz92mkh0nihrhy9";
+      };
+
+      buildInputs = [ ispell perl hunspell unzip ];
+
+      phases = ["unpackPhase" "installPhase"];
+        unpackCmd = ''
+        unzip $src ${dictFileName}.dic ${dictFileName}.aff -d src
+        '';
+      installPhase = ''
+        # hunspell dicts
+        install -dm755 "$out/share/hunspell"
+        install -m644 ${dictFileName}.dic "$out/share/hunspell/"
+        install -m644 ${dictFileName}.aff "$out/share/hunspell/"
+      '';
+
+      meta = with stdenv.lib; {
+        homepage = https://code.google.com/archive/p/hunspell-ru/;
+        description = shortDescription;
+        license = with licenses; [ lgpl3 ];
+        maintainers = with maintainers; [ ];
+        platforms = platforms.all;
+      };
+    };
+
+
 in {
 
   /* ENGLISH */
@@ -544,4 +579,13 @@ in {
     shortDescription = "German (Switzerland)";
     dictFileName = "de_CH";
   };
+
+  /* RUSSIAN */
+
+  ru-ru = mkDictFromBB {
+    shortName = "ru-ru";
+    shortDescription = "Russian (Russia)";
+    dictFileName = "ru_RU";
+  };
+
 }
