From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/81] nixpkgs docs: switch to nix-doc-tools builder
Date: Tue, 03 Sep 2019 17:42:36 +0000
Message-ID: <68020.patch.b11ab882bb61@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/b11ab882bb615e201c0423ebed7a92d647dca045
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix                             |  41 ++---
 doc/manual.xml                              |   2 +-
 doc/overrides.css                           |   9 --
 pkgs/tools/misc/nix-doc-tools/default.nix   | 163 +++++++++-----------
 pkgs/tools/misc/nix-doc-tools/lib.nix       | 108 +++++++++++++
 pkgs/tools/misc/nix-doc-tools/overrides.css |   9 ++
 6 files changed, 202 insertions(+), 130 deletions(-)
 delete mode 100644 doc/overrides.css
 create mode 100644 pkgs/tools/misc/nix-doc-tools/lib.nix
 create mode 100644 pkgs/tools/misc/nix-doc-tools/overrides.css

diff --git a/doc/default.nix b/doc/default.nix
index 3041a9058d7f..e495f2b80617 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -5,40 +5,19 @@ let
   functionDocs = import ./doc-customisation/lib-function-docs.nix { inherit locationsXml pkgs; };
 
   lib = pkgs.lib;
-  doc-support = pkgs.nix-doc-tools {
-    name = "nixpkgs-manual";
-    extra-paths = [
-      locationsXml
-      functionDocs
-    ];
-  };
-in pkgs.stdenv.mkDerivation {
-  name = "nixpkgs-manual";
-
-  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing xmlformat
-    docbook-index ];
 
+in pkgs.nix-doc-tools
+{
+  name = "nixpkgs-manual";
   src = ./.;
+  generated-files = [
+    locationsXml
+    functionDocs
+  ];
 
-  postPatch = ''
-    # Ensures we don't have the developer's files in the input.
-    rm -rf ./out
-    rm -f ./doc-support
-    ln -s ${doc-support} ./doc-support
-  '';
-
-  installPhase = ''
-    dest="$out/share/doc/nixpkgs"
-    mkdir -p "$(dirname "$dest")"
-    mv out/html "$dest"
-    mv out/epub/manual.epub "$dest/nixpkgs-manual.epub"
+  nativeBuildInputs = [ pkgs.pandoc ];
 
-    mkdir -p $out/nix-support/
-    echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
-    echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
+  preBuild = ''
+    ln -fs $(realpath ./generated/function-locations.xml) ./functions/library/locations.xml
   '';
-
-  passthru = {
-    inherit doc-support;
-  };
 }
diff --git a/doc/manual.xml b/doc/manual.xml
index ab845e1a1086..235824790746 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -2,7 +2,7 @@
       xmlns:xi="http://www.w3.org/2001/XInclude">
  <info>
   <title>Nixpkgs Users and Contributors Guide</title>
-  <subtitle>Version <xi:include href=".version" parse="text" />
+  <subtitle>Version <xi:include href="generated/version" parse="text" />
   </subtitle>
  </info>
  <xi:include href="introduction.chapter.xml" />
diff --git a/doc/overrides.css b/doc/overrides.css
deleted file mode 100644
index 4c7d4a31be2d..000000000000
--- a/doc/overrides.css
+++ /dev/null
@@ -1,9 +0,0 @@
-.docbook .xref img[src^=images\/callouts\/],
-.screen img,
-.programlisting img {
-    width: 1em;
-}
-
-.calloutlist img {
-    width: 1.5em;
-}
diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index c5c0dc88329d..908c31797f73 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -1,105 +1,90 @@
-{ lib, writeText, docbook_xsl_ns, fetchFromGitHub, stdenvNoCC
-, nodePackages, runCommand, docbook5, documentation-highlighter
-, buildEnv }:
+{ lib, callPackage, buildEnv, writeShellScriptBin, docbook_xsl_ns, stdenvNoCC }:
+{
+  name
+  , src
+  , generated-files ? []
+  , root-file-name ? "manual.xml"
+  , combined-file-name ? "manual-full.xml"
+  , nativeBuildInputs ? []
+  , preBuild ? ""
+}:
 let
-  version = lib.version;
-
-  epub-xsl = writeText "epub.xsl" ''
-    <?xml version='1.0'?>
-    <xsl:stylesheet
-      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-      version="1.0">
-      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
-      <xsl:import href="${./parameters.xsl}"/>
-    </xsl:stylesheet>
-  '';
-
-  chunk-xhtml-xsl = writeText "chunk-xhtml.xsl" ''
-    <?xml version='1.0'?>
-    <xsl:stylesheet
-      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-      version="1.0">
-      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
-      <xsl:import href="${./parameters.xsl}"/>
-    </xsl:stylesheet>
-  '';
+  doclib = callPackage ./lib.nix {};
 
-  onepage-xhtml-xsl = writeText "onepage-xhtml.xsl" ''
-    <?xml version='1.0'?>
-    <xsl:stylesheet
-      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-      version="1.0">
-      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
-      <xsl:import href="${./parameters.xsl}"/>
-    </xsl:stylesheet>
-  '';
-
-  elasticlunr = fetchFromGitHub {
-    owner = "weixsong";
-    repo = "elasticlunr.js";
-    # 2019-07-04
-    rev = "c468634165ecace8281f487a8f0e301a6880473b";
-    sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
+  generated = buildEnv {
+    name = "docs-tooling-${name}";
+    paths = [ doclib.standard-tools ] ++ generated-files;
   };
 
-  styles = stdenvNoCC.mkDerivation {
-    name = "doc-styles";
-    src = ./styles;
-
-    buildInputs = with nodePackages; [
-      less
-      svgo
-    ];
-
-    buildPhase = ''
-      # Skip the source svg files
-      rm *.src.svg
+  tools.build = writeShellScriptBin "docs-build" ''
+    PATH=${lib.makeBinPath (doclib.toolbox.build ++ nativeBuildInputs)}
 
-      # Optimize svg files
-      for f in *.svg; do svgo $f; done
+    set -eux
 
-      # Embed svg files in svg.less
-      for f in *.svg; do
-        token=''${f^^}
-        token=''${token//[^A-Z]/_}
-        token=SVG_''${token/%_SVG/}
-        substituteInPlace svg.less --replace "@$token" "'$(cat $f)'"
-      done
+    scratch=$(mktemp -d -t tmp.XXXXXXXXXX)
+    function finish {
+      rm -rf "$scratch"
+    }
+    trap finish EXIT
 
-      lessc index.less $out
-    '';
+    input="${root-file-name}"
+    output="$1"
 
-    dontInstall = true;
-  };
+    rm -f ./generated
+    ln -s ${generated} ./generated
 
-  standard-tools = runCommand "standard-doc-support" {}
-  ''
-    mkdir result
     (
-      cd result
-      ln -s ${docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
-      ln -s ${docbook_xsl_ns}/xml/xsl ./xsl
-      ln -s ${epub-xsl} ./epub.xsl
-      ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
-      ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
+      ${preBuild}
+    )
 
-      ln -s ${./xmlformat.conf} ./xmlformat.conf
-      ln -s ${documentation-highlighter} ./highlightjs
+    xmllint --nonet \
+      --xinclude \
+      --noxincludenode "$input" \
+      --output "${combined-file-name}"
+
+    # Build the HTML docs
+    mkdir -p "$output/share/doc/${name}/html"
+    cp -r ./generated/web/* "$output/share/doc/${name}/html"
+    chmod -R u+w "$output/share/doc/${name}/html"
+    xsltproc \
+      --nonet --xinclude \
+      --output "$output/share/doc/${name}/html/" \
+      ./generated/chunk-xhtml.xsl \
+      ${combined-file-name}
+
+    # Build the EPUB docs
+    mkdir -p "$scratch/epub/OEBPS"
+    xsltproc --nonet \
+      --output "$scratch/epub/" \
+      ./generated/epub.xsl \
+      ${combined-file-name}
+
+    cp ${doclib.epub-overrides} "$scratch/epub/OEBPS/override.css"
+    mkdir -p "$scratch/epub/OEBPS/images/callouts/"
+    cp ${docbook_xsl_ns}/xml/xsl/docbook/images/callouts/*.svg "$scratch/epub/OEBPS/images/callouts/"
+
+    echo "application/epub+zip" > "$scratch/mimetype"
+    zip -0Xq "$scratch/output.epub" "$scratch/mimetype"
+    rm "$scratch/mimetype"
+    (
+      cd "$scratch/epub/"
+      zip -Xr9D "$scratch/output.epub" *
+    )
+    mv "$scratch/output.epub" "$output/share/doc/${name}/${name}.epub"
 
-      ln -s ${./search.js} ./search.js
-      ln -s ${elasticlunr} ./elasticlunr
+    mkdir -p $output/nix-support/
+    echo "doc manual $output/share/doc/${name}/html index.html" >> $output/nix-support/hydra-build-products
+    echo "doc manual $output/share/doc/${name}/${name}.epub ${name}.epub" >> $output/nix-support/hydra-build-products
+  '';
+in stdenvNoCC.mkDerivation {
+  inherit name src;
 
-      echo -n "${version}" > ./version
+  buildInputs = [ tools.build ];
 
-      ln -s ${styles} ./style.css
-    )
-    mv result $out
+  buildPhase = ''
+    ls -la
+    docs-build $out
   '';
-in
-{ name
-, extra-paths ? []
-}:
-buildEnv {
-  name = "docs-tooling-${name}";
-  paths = [ standard-tools ] ++ extra-paths;
+
+  installPhase = ":";
 }
diff --git a/pkgs/tools/misc/nix-doc-tools/lib.nix b/pkgs/tools/misc/nix-doc-tools/lib.nix
new file mode 100644
index 000000000000..55ea7fe17c79
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/lib.nix
@@ -0,0 +1,108 @@
+{ lib, writeText, docbook_xsl_ns, fetchFromGitHub, stdenvNoCC
+, nodePackages, runCommand, docbook5, documentation-highlighter
+, libxml2, libxslt, zip, xmlformat, docbook-index, coreutils }:
+rec {
+  version = lib.version;
+
+  epub-overrides = ./overrides.css;
+
+  epub-xsl = writeText "epub.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  chunk-xhtml-xsl = writeText "chunk-xhtml.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  onepage-xhtml-xsl = writeText "onepage-xhtml.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  elasticlunr = fetchFromGitHub {
+    owner = "weixsong";
+    repo = "elasticlunr.js";
+    # 2019-07-04
+    rev = "c468634165ecace8281f487a8f0e301a6880473b";
+    sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
+  };
+
+  styles = stdenvNoCC.mkDerivation {
+    name = "doc-styles";
+    src = ./styles;
+
+    buildInputs = with nodePackages; [
+      less
+      svgo
+    ];
+
+    buildPhase = ''
+      # Skip the source svg files
+      rm *.src.svg
+
+      # Optimize svg files
+      for f in *.svg; do svgo $f; done
+
+      # Embed svg files in svg.less
+      for f in *.svg; do
+        token=''${f^^}
+        token=''${token//[^A-Z]/_}
+        token=SVG_''${token/%_SVG/}
+        substituteInPlace svg.less --replace "@$token" "'$(cat $f)'"
+      done
+
+      lessc index.less $out
+    '';
+
+    dontInstall = true;
+  };
+
+  standard-tools = runCommand "standard-doc-support" {}
+  ''
+    mkdir result
+    (
+      cd result
+      ln -s ${docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
+      ln -s ${docbook_xsl_ns}/xml/xsl ./xsl
+      ln -s ${epub-xsl} ./epub.xsl
+      ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
+      ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
+      ln -s ${./xmlformat.conf} ./xmlformat.conf
+      echo -n "${version}" > ./version
+
+      mkdir -p ./web/highlightjs
+	    cp ${documentation-highlighter}/highlight.pack.js ./web/highlightjs/
+	    cp ${documentation-highlighter}/LICENSE ./web/highlightjs/
+	    cp ${documentation-highlighter}/mono-blue.css ./web/highlightjs/
+	    cp ${documentation-highlighter}/loader.js ./web/highlightjs/
+      cp ${./search.js} ./web/search.js
+      cp -r ${elasticlunr}/elasticlunr.min.js ./web/elasticlunr.min.js
+      cp ${styles} ./web/style.css
+      cp ${epub-overrides} ./web/overrides.css
+
+      chmod -R u+w ./web
+    )
+    mv result $out
+  '';
+
+  toolbox = {
+    build = [ libxml2 libxslt zip xmlformat docbook-index coreutils ];
+  };
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/overrides.css b/pkgs/tools/misc/nix-doc-tools/overrides.css
new file mode 100644
index 000000000000..4c7d4a31be2d
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/overrides.css
@@ -0,0 +1,9 @@
+.docbook .xref img[src^=images\/callouts\/],
+.screen img,
+.programlisting img {
+    width: 1em;
+}
+
+.calloutlist img {
+    width: 1.5em;
+}
