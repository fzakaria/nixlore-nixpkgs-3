From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 01 Oct 2019 13:45:49 +0000
Message-ID: <70177.patch.4a377fd6179c@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177/commits/4a377fd6179c998ae779a7eac8b567afb116acc6
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 79 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 ++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/data/fonts/openmoji/default.nix

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
new file mode 100644
index 000000000000..0e6843c07451
--- /dev/null
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -0,0 +1,79 @@
+{ stdenv
+, fetchFromGitHub
+, scfbuild
+, variant ? "color" # "color" or "black"
+}:
+
+let
+  filename = builtins.replaceStrings
+    [ "color"              "black"              ]
+    [ "OpenMoji-Color.ttf" "OpenMoji-Black.ttf" ]
+    variant;
+
+in stdenv.mkDerivation rec {
+  pname = "openmoji";
+  version = "12.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hfg-gmuend";
+    repo = pname;
+    rev = version;
+    sha256 = "0h8sr74gbdmcm8vv8pxlig50mmbf9w9lh4p8ih2lqqi5iry1dvhj";
+  };
+
+  nativeBuildInputs = [
+    scfbuild
+  ];
+
+  # Some id and data-* attributes in the svg files contain unicode characters,
+  # which scfbuild (a python2 program) does not like
+  # (https://github.com/13rac1/scfbuild/issues/14).
+  # Fortunately, it's only metadata which we can remove:
+  postPatch = ''
+    sed -Ei 's/(id|data-[^=]*)="[^"]*"//g' black/svg/*.svg color/svg/*.svg
+  '';
+
+  buildPhase = ''
+    # Bash reimplementation of helpers/export-svg-font.js
+    # so we don't need to build all the node deps first
+    hexcodes=()
+    missingGlyphBlack='./black/svg/25A1.svg'
+    missingGlyphColor='./color/svg/25A1.svg'
+    for f in ./color/svg/*.svg; do
+      basename=$(basename "$f" .svg)
+      hexcodes+=(''${basename//-/ })
+      filename=$(basename "$f");
+      cp "./color/svg/$filename" "./font/tmp-color/$filename"
+      cp "./black/svg/$filename" "./font/tmp-black/$filename"
+    done
+
+    hexcodes=($(uniq<<<"$hexcodes"))
+
+    for h in $hexcodes; do
+      filename="$h.svg"
+      if [ ! -e "./color/svg/$filename" ]; then
+        echo "$h is missing -> substitute with \"Missing Glyph\": $filename"
+        cp $missingGlyphColor "./font/tmp-color/$filename"
+        cp $missingGlyphBlack "./font/tmp-black/$filename"
+      fi
+    done
+
+    # Actually build the font:
+    cd font
+    scfbuild -c scfbuild-${variant}.yml
+  '';
+
+  installPhase = ''
+    install -Dm644 ${filename} $out/share/fonts/truetype/${filename}
+  '';
+
+  meta = with stdenv.lib; {
+    license = licenses.cc-by-sa-40;
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.all;
+    homepage = "https://openmoji.org/";
+    downloadPage = "https://github.com/hfg-gmuend/openmoji/releases";
+    description = "Open-source emojis for designers, developers and everyone else";
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a0ac74a862c..88daca494c0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22589,6 +22589,10 @@ in
 
   open-sans = callPackage ../data/fonts/open-sans { };
 
+  openmoji-color = callPackage ../data/fonts/openmoji { variant = "color"; };
+
+  openmoji-black = callPackage ../data/fonts/openmoji { variant = "black"; };
+
   openzone-cursors = callPackage ../data/themes/openzone { };
 
   oranchelo-icon-theme = callPackage ../data/icons/oranchelo-icon-theme { };
