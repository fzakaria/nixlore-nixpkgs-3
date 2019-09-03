From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/81] doc-support: initial move (wip)
Date: Tue, 03 Sep 2019 17:42:28 +0000
Message-ID: <68020.patch.e109d758daf1@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/e109d758daf12e0d7f4e5641308eade75cdf5ce9
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-customisation/lib-function-docs.nix   |  27 ++
 .../lib-function-locations.nix                |  87 ++++
 doc/doc-support/default.nix                   | 101 -----
 doc/doc-support/lib-function-docs.nix         |  27 --
 doc/doc-support/lib-function-locations.nix    |  87 ----
 doc/doc-support/parameters.xsl                | 194 --------
 doc/doc-support/search.js                     | 284 ------------
 doc/doc-support/styles/base.less              |  56 ---
 doc/doc-support/styles/callouts.less          |  80 ----
 doc/doc-support/styles/close.src.svg          |  76 ----
 doc/doc-support/styles/close.svg              |  43 --
 doc/doc-support/styles/colors.less            |   7 -
 doc/doc-support/styles/docbook.less           |  61 ---
 doc/doc-support/styles/float-toc.less         | 120 -----
 doc/doc-support/styles/header.less            | 178 --------
 .../styles/hljs/hljs-mono-blue.less           |  59 ---
 doc/doc-support/styles/hljs/index.less        |   1 -
 doc/doc-support/styles/hljs/test.less         |  48 --
 doc/doc-support/styles/index.less             |  21 -
 doc/doc-support/styles/logo.svg               |   1 -
 doc/doc-support/styles/nixos.svg              |   1 -
 doc/doc-support/styles/right-arrow.src.svg    |  66 ---
 doc/doc-support/styles/right-arrow.svg        |  35 --
 doc/doc-support/styles/search.less            |  96 ----
 doc/doc-support/styles/search.svg             |   1 -
 doc/doc-support/styles/svg.less               |  34 --
 doc/doc-support/styles/theme.less             |  15 -
 doc/doc-support/styles/toc.less               |  24 -
 doc/doc-support/styles/up-arrow.src.svg       |  73 ---
 doc/doc-support/styles/up-arrow.svg           |  35 --
 .../styles/vendors/aardvarklegs/aal.less      | 103 -----
 doc/doc-support/styles/vendors/normalize.less | 420 ------------------
 .../styles/vendors/sdr-responsive/debug.less  |  23 -
 .../styles/vendors/sdr-responsive/index.less  |   3 -
 .../vendors/sdr-responsive/responsive.less    | 103 -----
 pkgs/tools/misc/nix-doc-tools/default.nix     | 101 +++++
 pkgs/tools/misc/nix-doc-tools/parameters.xsl  | 194 ++++++++
 pkgs/tools/misc/nix-doc-tools/search.js       | 284 ++++++++++++
 .../tools/misc/nix-doc-tools/styles/base.less |  56 +++
 .../misc/nix-doc-tools/styles/callouts.less   |  80 ++++
 .../misc/nix-doc-tools/styles/close.src.svg   |  76 ++++
 .../tools/misc/nix-doc-tools/styles/close.svg |  43 ++
 .../misc/nix-doc-tools/styles/colors.less     |   7 +
 .../misc/nix-doc-tools/styles/docbook.less    |  61 +++
 .../misc/nix-doc-tools/styles/float-toc.less  | 120 +++++
 .../misc/nix-doc-tools/styles/header.less     | 178 ++++++++
 .../styles/hljs/hljs-mono-blue.less           |  59 +++
 .../misc/nix-doc-tools/styles/hljs/index.less |   1 +
 .../misc/nix-doc-tools/styles/hljs/test.less  |  48 ++
 .../misc/nix-doc-tools/styles/index.less      |  21 +
 pkgs/tools/misc/nix-doc-tools/styles/logo.svg |   1 +
 .../tools/misc/nix-doc-tools/styles/nixos.svg |   1 +
 .../nix-doc-tools/styles/right-arrow.src.svg  |  66 +++
 .../misc/nix-doc-tools/styles/right-arrow.svg |  35 ++
 .../misc/nix-doc-tools/styles/search.less     |  96 ++++
 .../misc/nix-doc-tools/styles/search.svg      |   1 +
 pkgs/tools/misc/nix-doc-tools/styles/svg.less |  34 ++
 .../misc/nix-doc-tools/styles/theme.less      |  15 +
 pkgs/tools/misc/nix-doc-tools/styles/toc.less |  24 +
 .../nix-doc-tools/styles/up-arrow.src.svg     |  73 +++
 .../misc/nix-doc-tools/styles/up-arrow.svg    |  35 ++
 .../styles/vendors/aardvarklegs/aal.less      | 103 +++++
 .../styles/vendors/normalize.less             | 420 ++++++++++++++++++
 .../styles/vendors/sdr-responsive/debug.less  |  23 +
 .../styles/vendors/sdr-responsive/index.less  |   3 +
 .../vendors/sdr-responsive/responsive.less    | 103 +++++
 66 files changed, 2476 insertions(+), 2476 deletions(-)
 create mode 100644 doc/doc-customisation/lib-function-docs.nix
 create mode 100644 doc/doc-customisation/lib-function-locations.nix
 delete mode 100644 doc/doc-support/default.nix
 delete mode 100644 doc/doc-support/lib-function-docs.nix
 delete mode 100644 doc/doc-support/lib-function-locations.nix
 delete mode 100644 doc/doc-support/parameters.xsl
 delete mode 100644 doc/doc-support/search.js
 delete mode 100644 doc/doc-support/styles/base.less
 delete mode 100644 doc/doc-support/styles/callouts.less
 delete mode 100644 doc/doc-support/styles/close.src.svg
 delete mode 100644 doc/doc-support/styles/close.svg
 delete mode 100644 doc/doc-support/styles/colors.less
 delete mode 100644 doc/doc-support/styles/docbook.less
 delete mode 100644 doc/doc-support/styles/float-toc.less
 delete mode 100644 doc/doc-support/styles/header.less
 delete mode 100644 doc/doc-support/styles/hljs/hljs-mono-blue.less
 delete mode 100644 doc/doc-support/styles/hljs/index.less
 delete mode 100644 doc/doc-support/styles/hljs/test.less
 delete mode 100644 doc/doc-support/styles/index.less
 delete mode 100644 doc/doc-support/styles/logo.svg
 delete mode 100644 doc/doc-support/styles/nixos.svg
 delete mode 100644 doc/doc-support/styles/right-arrow.src.svg
 delete mode 100644 doc/doc-support/styles/right-arrow.svg
 delete mode 100644 doc/doc-support/styles/search.less
 delete mode 100644 doc/doc-support/styles/search.svg
 delete mode 100644 doc/doc-support/styles/svg.less
 delete mode 100644 doc/doc-support/styles/theme.less
 delete mode 100644 doc/doc-support/styles/toc.less
 delete mode 100644 doc/doc-support/styles/up-arrow.src.svg
 delete mode 100644 doc/doc-support/styles/up-arrow.svg
 delete mode 100644 doc/doc-support/styles/vendors/aardvarklegs/aal.less
 delete mode 100644 doc/doc-support/styles/vendors/normalize.less
 delete mode 100644 doc/doc-support/styles/vendors/sdr-responsive/debug.less
 delete mode 100644 doc/doc-support/styles/vendors/sdr-responsive/index.less
 delete mode 100644 doc/doc-support/styles/vendors/sdr-responsive/responsive.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/default.nix
 create mode 100644 pkgs/tools/misc/nix-doc-tools/parameters.xsl
 create mode 100644 pkgs/tools/misc/nix-doc-tools/search.js
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/base.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/callouts.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/close.src.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/close.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/colors.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/docbook.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/float-toc.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/header.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/hljs/hljs-mono-blue.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/hljs/index.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/hljs/test.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/index.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/logo.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/nixos.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/right-arrow.src.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/right-arrow.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/search.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/search.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/svg.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/theme.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/toc.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/up-arrow.src.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/up-arrow.svg
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/vendors/aardvarklegs/aal.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/vendors/normalize.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/debug.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/index.less
 create mode 100644 pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/responsive.less

diff --git a/doc/doc-customisation/lib-function-docs.nix b/doc/doc-customisation/lib-function-docs.nix
new file mode 100644
index 000000000000..fc9a36c259cb
--- /dev/null
+++ b/doc/doc-customisation/lib-function-docs.nix
@@ -0,0 +1,27 @@
+# Generates the documentation for library functons via nixdoc. To add
+# another library function file to this list, the include list in the
+# file `doc/functions/library.xml` must also be updated.
+
+{ pkgs ? import ./.. {}, locationsXml }:
+
+with pkgs; stdenv.mkDerivation {
+  name = "nixpkgs-lib-docs";
+  src = ./../../lib;
+
+  buildInputs = [ nixdoc ];
+  installPhase = ''
+    mkdir -p $out/function-docs
+    function docgen {
+      nixdoc -c "$1" -d "$2" -f "../lib/$1.nix"  > "$out/function-docs/$1.xml"
+    }
+
+    mkdir -p $out
+    ln -s ${locationsXml}/function-locations.xml $out/function-docs/locations.xml
+
+    docgen strings 'String manipulation functions'
+    docgen trivial 'Miscellaneous functions'
+    docgen lists 'List manipulation functions'
+    docgen debug 'Debugging functions'
+    docgen options 'NixOS / nixpkgs option handling'
+  '';
+}
diff --git a/doc/doc-customisation/lib-function-locations.nix b/doc/doc-customisation/lib-function-locations.nix
new file mode 100644
index 000000000000..c8db6c080eb9
--- /dev/null
+++ b/doc/doc-customisation/lib-function-locations.nix
@@ -0,0 +1,87 @@
+{ pkgs ? (import ./.. { }), nixpkgs ? { }}:
+let
+  revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.revision or "master");
+
+  libDefPos = set:
+    builtins.map
+      (name: {
+        name = name;
+        location = builtins.unsafeGetAttrPos name set;
+      })
+      (builtins.attrNames set);
+
+  libset = toplib:
+    builtins.map
+      (subsetname: {
+        subsetname = subsetname;
+        functions = libDefPos toplib.${subsetname};
+      })
+      (builtins.filter
+        (name: builtins.isAttrs toplib.${name})
+        (builtins.attrNames toplib));
+
+  nixpkgsLib = pkgs.lib;
+
+  flattenedLibSubset = { subsetname, functions }:
+  builtins.map
+    (fn: {
+      name = "lib.${subsetname}.${fn.name}";
+      value = fn.location;
+    })
+    functions;
+
+  locatedlibsets = libs: builtins.map flattenedLibSubset (libset libs);
+  removeFilenamePrefix = prefix: filename:
+    let
+    prefixLen = (builtins.stringLength prefix) + 1; # +1 to remove the leading /
+      filenameLen = builtins.stringLength filename;
+      substr = builtins.substring prefixLen filenameLen filename;
+      in substr;
+
+  removeNixpkgs = removeFilenamePrefix (builtins.toString pkgs.path);
+
+  liblocations =
+    builtins.filter
+      (elem: elem.value != null)
+      (nixpkgsLib.lists.flatten
+        (locatedlibsets nixpkgsLib));
+
+  fnLocationRelative = { name, value }:
+    {
+      inherit name;
+      value = value // { file = removeNixpkgs value.file; };
+    };
+
+  relativeLocs = (builtins.map fnLocationRelative liblocations);
+  sanitizeId = builtins.replaceStrings
+    [ "'"      ]
+    [ "-prime" ];
+
+  urlPrefix = "https://github.com/NixOS/nixpkgs/blob/${revision}";
+  xmlstrings = (nixpkgsLib.strings.concatMapStrings
+      ({ name, value }:
+      ''
+      <section><title>${name}</title>
+        <para xml:id="${sanitizeId name}">
+        Located at
+        <link
+          xlink:href="${urlPrefix}/${value.file}#L${builtins.toString value.line}">${value.file}:${builtins.toString value.line}</link>
+        in  <literal>&lt;nixpkgs&gt;</literal>.
+        </para>
+        </section>
+      '')
+      relativeLocs);
+
+in pkgs.writeTextFile {
+  name = "function-locations.xml";
+  destination = "/function-locations.xml";
+  text = ''
+    <section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         version="5">
+         <title>All the locations for every lib function</title>
+         <para>This file is only for inclusion by other files.</para>
+         ${xmlstrings}
+    </section>
+  '';
+}
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
deleted file mode 100644
index 991d7fefc830..000000000000
--- a/doc/doc-support/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ pkgs ? (import ../.. {}), nixpkgs ? { }}:
-let
-  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
-  functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
-  version = pkgs.lib.version;
-
-  epub-xsl = pkgs.writeText "epub.xsl" ''
-    <?xml version='1.0'?>
-    <xsl:stylesheet
-      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-      version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
-      <xsl:import href="${./parameters.xsl}"/>
-    </xsl:stylesheet>
-  '';
-
-  chunk-xhtml-xsl = pkgs.writeText "chunk-xhtml.xsl" ''
-    <?xml version='1.0'?>
-    <xsl:stylesheet
-      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-      version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
-      <xsl:import href="${./parameters.xsl}"/>
-    </xsl:stylesheet>
-  '';
-
-  onepage-xhtml-xsl = pkgs.writeText "onepage-xhtml.xsl" ''
-    <?xml version='1.0'?>
-    <xsl:stylesheet
-      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-      version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
-      <xsl:import href="${./parameters.xsl}"/>
-    </xsl:stylesheet>
-  '';
-
-  elasticlunr = pkgs.fetchFromGitHub {
-    owner = "weixsong";
-    repo = "elasticlunr.js";
-    # 2019-07-04
-    rev = "c468634165ecace8281f487a8f0e301a6880473b";
-    sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
-  };
-
-  styles = pkgs.stdenvNoCC.mkDerivation {
-    name = "doc-styles";
-    src = ./styles;
-
-    buildInputs = with pkgs.nodePackages; [
-      less
-      svgo
-    ];
-
-    buildPhase = ''
-      # Skip the source svg files
-      rm *.src.svg
-
-      # Optimize svg files
-      for f in *.svg; do svgo $f; done
-
-      # Embed svg files in svg.less
-      for f in *.svg; do
-        token=''${f^^}
-        token=''${token//[^A-Z]/_}
-        token=SVG_''${token/%_SVG/}
-        substituteInPlace svg.less --replace "@$token" "'$(cat $f)'"
-      done
-
-      lessc index.less $out
-    '';
-
-    dontInstall = true;
-  };
-
-  standard-tools = pkgs.runCommand "standard-doc-support" {}
-  ''
-    mkdir result
-    (
-      cd result
-      ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
-      ln -s ${pkgs.docbook_xsl_ns}/xml/xsl ./xsl
-      ln -s ${epub-xsl} ./epub.xsl
-      ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
-      ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
-
-      ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
-      ln -s ${pkgs.documentation-highlighter} ./highlightjs
-
-      ln -s ${./search.js} ./search.js
-      ln -s ${elasticlunr} ./elasticlunr
-
-      echo -n "${version}" > ./version
-
-      ln -s ${styles} ./style.css
-    )
-    mv result $out
-  '';
-in pkgs.buildEnv {
-  name = "docs-tooling";
-  paths = [ standard-tools locationsXml functionDocs ];
-}
diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
deleted file mode 100644
index fc9a36c259cb..000000000000
--- a/doc/doc-support/lib-function-docs.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-# Generates the documentation for library functons via nixdoc. To add
-# another library function file to this list, the include list in the
-# file `doc/functions/library.xml` must also be updated.
-
-{ pkgs ? import ./.. {}, locationsXml }:
-
-with pkgs; stdenv.mkDerivation {
-  name = "nixpkgs-lib-docs";
-  src = ./../../lib;
-
-  buildInputs = [ nixdoc ];
-  installPhase = ''
-    mkdir -p $out/function-docs
-    function docgen {
-      nixdoc -c "$1" -d "$2" -f "../lib/$1.nix"  > "$out/function-docs/$1.xml"
-    }
-
-    mkdir -p $out
-    ln -s ${locationsXml}/function-locations.xml $out/function-docs/locations.xml
-
-    docgen strings 'String manipulation functions'
-    docgen trivial 'Miscellaneous functions'
-    docgen lists 'List manipulation functions'
-    docgen debug 'Debugging functions'
-    docgen options 'NixOS / nixpkgs option handling'
-  '';
-}
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
deleted file mode 100644
index c8db6c080eb9..000000000000
--- a/doc/doc-support/lib-function-locations.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ pkgs ? (import ./.. { }), nixpkgs ? { }}:
-let
-  revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.revision or "master");
-
-  libDefPos = set:
-    builtins.map
-      (name: {
-        name = name;
-        location = builtins.unsafeGetAttrPos name set;
-      })
-      (builtins.attrNames set);
-
-  libset = toplib:
-    builtins.map
-      (subsetname: {
-        subsetname = subsetname;
-        functions = libDefPos toplib.${subsetname};
-      })
-      (builtins.filter
-        (name: builtins.isAttrs toplib.${name})
-        (builtins.attrNames toplib));
-
-  nixpkgsLib = pkgs.lib;
-
-  flattenedLibSubset = { subsetname, functions }:
-  builtins.map
-    (fn: {
-      name = "lib.${subsetname}.${fn.name}";
-      value = fn.location;
-    })
-    functions;
-
-  locatedlibsets = libs: builtins.map flattenedLibSubset (libset libs);
-  removeFilenamePrefix = prefix: filename:
-    let
-    prefixLen = (builtins.stringLength prefix) + 1; # +1 to remove the leading /
-      filenameLen = builtins.stringLength filename;
-      substr = builtins.substring prefixLen filenameLen filename;
-      in substr;
-
-  removeNixpkgs = removeFilenamePrefix (builtins.toString pkgs.path);
-
-  liblocations =
-    builtins.filter
-      (elem: elem.value != null)
-      (nixpkgsLib.lists.flatten
-        (locatedlibsets nixpkgsLib));
-
-  fnLocationRelative = { name, value }:
-    {
-      inherit name;
-      value = value // { file = removeNixpkgs value.file; };
-    };
-
-  relativeLocs = (builtins.map fnLocationRelative liblocations);
-  sanitizeId = builtins.replaceStrings
-    [ "'"      ]
-    [ "-prime" ];
-
-  urlPrefix = "https://github.com/NixOS/nixpkgs/blob/${revision}";
-  xmlstrings = (nixpkgsLib.strings.concatMapStrings
-      ({ name, value }:
-      ''
-      <section><title>${name}</title>
-        <para xml:id="${sanitizeId name}">
-        Located at
-        <link
-          xlink:href="${urlPrefix}/${value.file}#L${builtins.toString value.line}">${value.file}:${builtins.toString value.line}</link>
-        in  <literal>&lt;nixpkgs&gt;</literal>.
-        </para>
-        </section>
-      '')
-      relativeLocs);
-
-in pkgs.writeTextFile {
-  name = "function-locations.xml";
-  destination = "/function-locations.xml";
-  text = ''
-    <section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         version="5">
-         <title>All the locations for every lib function</title>
-         <para>This file is only for inclusion by other files.</para>
-         ${xmlstrings}
-    </section>
-  '';
-}
diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
deleted file mode 100644
index 69f9fd9f76e7..000000000000
--- a/doc/doc-support/parameters.xsl
+++ /dev/null
@@ -1,194 +0,0 @@
-<?xml version='1.0'?>
-<xsl:stylesheet
- xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
- xmlns:d="http://docbook.org/ns/docbook"
- version="1.0">
- <!--
-  `ul` option puts the `ul` underneat the parent's `li`, whereas `dd` and `dt` (default)
-   puts the list of child articles in a peer to the parent. Using ul is easier to target
-   with pure CSS.
- -->
- <xsl:param name="toc.list.type" select="'ul'" />
- <xsl:param name="section.autolabel" select="1" />
- <xsl:param name="section.label.includes.component.label" select="1" />
- <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
- <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js ./index.js'" />
- <xsl:param name="xref.with.number.and.title" select="1" />
- <xsl:param name="use.id.as.filename" select="1" />
- <xsl:param name="chunker.output.encoding" select="'UTF-8'" />
- <xsl:param name="toc.section.depth" select="99" />
- <xsl:param name="admon.style" select="''" />
- <xsl:param name="callout.graphics.extension" select="'.svg'" />
- <!--
-  Interacts with chunking to make sure each chunk (ie: .html output file)
-  gets a ToC.
-  http://www.sagehill.net/docbookxsl/TOCcontrol.html#SectionTocs
- -->
- <xsl:param name="generate.section.toc.level" select="1" />
-
-<!-- <xsl:param name="qanda.in.toc" select="1" />-->
-<xsl:template name="make.toc">
-  <xsl:param name="toc-context" select="."/>
-  <xsl:param name="toc.title.p" select="true()"/>
-  <xsl:param name="nodes" select="/NOT-AN-ELEMENT"/>
-  <xsl:variable name="root-nodes" select="/"/>
-
-  <xsl:variable name="nodes.plus" select="$root-nodes | d:qandaset"/>
-
-  <xsl:variable name="toc.title">
-   <xsl:if test="$toc.title.p">
-    <xsl:choose>
-     <xsl:when test="$make.clean.html != 0">
-      <div class="toc-title">
-       <xsl:call-template name="gentext">
-        <xsl:with-param name="key">TableofContents</xsl:with-param>
-       </xsl:call-template>
-      </div>
-     </xsl:when>
-     <xsl:otherwise>
-      <p>
-       <strong>
-        <xsl:call-template name="gentext">
-         <xsl:with-param name="key">TableofContents</xsl:with-param>
-        </xsl:call-template>
-       </strong>
-      </p>
-     </xsl:otherwise>
-    </xsl:choose>
-   </xsl:if>
-  </xsl:variable>
-
-  <xsl:choose>
-   <xsl:when test="$manual.toc != ''">
-    <xsl:variable name="id">
-     <xsl:call-template name="object.id"/>
-    </xsl:variable>
-    <xsl:variable name="toc" select="document($manual.toc, .)"/>
-    <xsl:variable name="tocentry" select="$toc//d:tocentry[@linkend=$id]"/>
-    <xsl:if test="$tocentry and $tocentry/*">
-     <div class="toc">
-      <xsl:copy-of select="$toc.title"/>
-      <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
-       <xsl:call-template name="toc.list.attributes">
-        <xsl:with-param name="toc-context" select="$toc-context"/>
-        <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
-        <xsl:with-param name="nodes" select="$root-nodes"/>
-       </xsl:call-template>
-       <xsl:call-template name="manual-toc">
-        <xsl:with-param name="tocentry" select="$tocentry/*[1]"/>
-       </xsl:call-template>
-      </xsl:element>
-     </div>
-    </xsl:if>
-   </xsl:when>
-   <xsl:otherwise>
-    <xsl:choose>
-     <xsl:when test="$qanda.in.toc != 0">
-      <xsl:if test="$nodes.plus">
-       <div class="toc">
-        <xsl:copy-of select="$toc.title"/>
-        <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
-         <xsl:call-template name="toc.list.attributes">
-          <xsl:with-param name="toc-context" select="$toc-context"/>
-          <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
-          <xsl:with-param name="nodes" select="$root-nodes"/>
-         </xsl:call-template>
-         <xsl:apply-templates select="$nodes.plus" mode="toc">
-          <xsl:with-param name="toc-context" select="$toc-context"/>
-         </xsl:apply-templates>
-        </xsl:element>
-       </div>
-      </xsl:if>
-     </xsl:when>
-     <xsl:otherwise>
-      <xsl:if test="$root-nodes">
-       <div class="toc">
-        <xsl:copy-of select="$toc.title"/>
-        <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
-         <xsl:call-template name="toc.list.attributes">
-          <xsl:with-param name="toc-context" select="$toc-context"/>
-          <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
-          <xsl:with-param name="nodes" select="$root-nodes"/>
-         </xsl:call-template>
-         <xsl:apply-templates select="$root-nodes" mode="toc">
-          <xsl:with-param name="toc-context" select="$toc-context"/>
-         </xsl:apply-templates>
-        </xsl:element>
-       </div>
-      </xsl:if>
-     </xsl:otherwise>
-    </xsl:choose>
-
-   </xsl:otherwise>
-  </xsl:choose>
- </xsl:template>
-
-
-
- <xsl:template name="toc.contexutalization.classes">
-  <xsl:param name="toc-context" />
-  <xsl:param name="initial" select="''" />
-
-  <xsl:attribute name="class">
-   <xsl:value-of select="$initial" />
-   <xsl:if test=". = $toc-context"> current-page</xsl:if>
-   <xsl:if test="./descendant-or-self::node() = $toc-context"> current-section</xsl:if>
-  </xsl:attribute>
- </xsl:template>
-
- <xsl:template name="toc.line">
-  <xsl:param name="toc-context" select="."/>
-  <xsl:param name="depth" select="1"/>
-  <xsl:param name="depth.from.context" select="8"/>
-
-  <xsl:call-template name="toc.contexutalization.classes">
-   <xsl:with-param name="toc-context" select="$toc-context" />
-  </xsl:call-template>
-
-  <span>
-
-   <xsl:call-template name="toc.contexutalization.classes">
-    <xsl:with-param name="toc-context" select="$toc-context" />
-    <xsl:with-param name="initial">
-     <xsl:value-of select="local-name(.)"/>
-    </xsl:with-param>
-   </xsl:call-template>
-
-   <!-- * if $autotoc.label.in.hyperlink is zero, then output the label -->
-   <!-- * before the hyperlinked title (as the DSSSL stylesheet does) -->
-   <xsl:if test="$autotoc.label.in.hyperlink = 0">
-    <xsl:variable name="label">
-     <xsl:apply-templates select="." mode="label.markup"/>
-    </xsl:variable>
-    <xsl:copy-of select="$label"/>
-    <xsl:if test="$label != ''">
-     <xsl:value-of select="$autotoc.label.separator"/>
-    </xsl:if>
-   </xsl:if>
-
-   <a>
-    <xsl:attribute name="href">
-     <xsl:call-template name="href.target">
-      <xsl:with-param name="context" select="$toc-context"/>
-      <xsl:with-param name="toc-context" select="$toc-context"/>
-     </xsl:call-template>
-    </xsl:attribute>
-
-    <!-- * if $autotoc.label.in.hyperlink is non-zero, then output the label -->
-    <!-- * as part of the hyperlinked title -->
-    <xsl:if test="not($autotoc.label.in.hyperlink = 0)">
-     <xsl:variable name="label">
-      <xsl:apply-templates select="." mode="label.markup"/>
-     </xsl:variable>
-     <xsl:copy-of select="$label"/>
-     <xsl:if test="$label != ''">
-      <xsl:value-of select="$autotoc.label.separator"/>
-     </xsl:if>
-    </xsl:if>
-
-    <xsl:apply-templates select="." mode="titleabbrev.markup"/>
-   </a>
-  </span>
- </xsl:template>
-
-</xsl:stylesheet>
diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
deleted file mode 100644
index fb21d44dd4dd..000000000000
--- a/doc/doc-support/search.js
+++ /dev/null
@@ -1,284 +0,0 @@
-"use strict";
-
-document.addEventListener("DOMContentLoaded", function(event) {
-    const $body = document.body;
-
-    // Allows applying rules that would break usability without JS
-    $body.classList.add("with-javascript");
-
-    // Adds the expected viewport tag dynamically.
-    // This is because the current docbook output will not add one.
-    const metaTag = document.createElement("meta");
-    metaTag.name = "viewport";
-    metaTag.content = "width=device-width, initial-scale=1";
-    document.querySelector("head").appendChild(metaTag);
-
-    // Adds the search engine
-    new SearchEngine();
-
-    // Enhance the navigation
-    enhanceNavigation();
-
-    makeGlobalTOC();
-});
-
-// Copies the docbook TOC.
-// The original one will be kept with all non-active nodes closed.
-// The one we copy is the global menu.
-const makeGlobalTOC = function () {
-    const $body = document.body;
-
-    const $candidates = [].concat(
-        Array.from($body.querySelectorAll(".section > .toc")),
-        Array.from($body.querySelectorAll(".chapter > .toc")),
-        Array.from($body.querySelectorAll(".book > .toc"))
-    )
-    if ($candidates.length > 0) {
-        const $global_toc = document.createElement("div");
-        $global_toc.id = "global_toc";
-
-        const $toc = $candidates[0].cloneNode(true);
-        $global_toc.appendChild($toc);
-        $body.append($global_toc);
-    }
-    else {
-        console.warn("Couln't find TOC");
-    }
-}
-
-const enhanceNavigation = function() {
-    // Adds a copy of the "up" link to the header
-    let up_td = document.querySelector(".navfooter tr:first-child [align=center]").cloneNode(true);
-    // If "Up" isn't there, use "Home"...
-    if (!up_td.querySelector("a")) {
-        up_td = document.querySelector(".navfooter tr:last-child [align=center]").cloneNode(true);
-    }
-    const next_td = document.querySelector(".navheader tr:last-child td[align=right]");
-    next_td.parentNode.insertBefore(up_td, next_td);
-}
-
-const getDocumentationTitle = () => {
-    const $link = document.querySelector("head > link[rel=home]");
-    if (!$link) {
-        return "";
-    }
-
-    return $link.title;
-};
-
-const SearchEngine = function() {
-    const self = this;
-
-    // http://elasticlunr.com/docs/configuration.js.html
-    const cfg = {
-        //fields: {title: {boost: 2}, body: {boost: 1}}
-    };
-    window.search = this;
-
-    const initDOM = function() {
-        const root = document.createElement("div");
-        root.id = "search-engine";
-        root.classList.add("is-loading");
-        root.style.display = "none";
-        self.root = root;
-
-        // Lazily builds a DOM.
-        root.innerHTML = `
-            <div class="status">(Fetching search index...)</div>
-            <input type="search" />
-            <div class="results"></div>
-        `;
-        document.getElementsByTagName("body")[0].prepend(root);
-
-        // Attaches to input events
-        const input = root.querySelector("input");
-        self.input = input;
-        input.placeholder = "Search the " + getDocumentationTitle() + "...";
-        input.addEventListener("keyup", (event) => search(event.target.value));
-
-        // Adds a search icon to the header
-        const icon = document.createElement("td");
-        icon.classList.add("search-engine");
-        icon.innerHTML = `
-            <button>Search</button>
-        `;
-        document.querySelector(".navheader tr:last-child").prepend(icon);
-        const button = icon.querySelector("button");
-        button.addEventListener("click", (event) => {
-            if (root.style.display === "none") {
-                show();
-            }
-            else {
-                hide();
-            }
-        });
-    };
-
-    const show = function() {
-        document.body.classList.add("with-search");
-        self.root.style.display = "block";
-        self.input.focus();
-    }
-
-    const hide = function() {
-        document.body.classList.remove("with-search");
-        self.root.style.display = "none";
-    }
-
-    const search = function (term) {
-        const $results = self.root.querySelector(".results");
-        const results = self.index.search(term, cfg);
-
-        // Lazily empties search results
-        $results.innerHTML = "";
-        $results.classList.remove("is-empty");
-
-        if (term.trim() === "") {
-            return;
-        }
-
-        const resultsList = document.createElement("ul");
-        resultsList.append(...results.map((result) => {
-            const el = document.createElement("li");
-            const link = document.createElement("a");
-            link.href = result.ref;
-            link.innerText = result.doc.title
-            el.append(link);
-            const para = document.createElement("p");
-            para.innerHTML = makeTeaser(result.doc.body, term.split(" "))
-            el.append(para);
-
-            // Clicks the link from the result row.
-            // This way the clickable target is MUCH larger
-            el.addEventListener("click", (event) => {
-                link.click();
-                // We're following an anchor to the current page? close the search!
-                if (window.location.href.split("#")[0] === link.href.split("#")[0]) {
-                    hide();
-                }
-            });
-
-            return el;
-        }));
-        $results.append(resultsList);
-
-        if (results.length === 0) {
-            $results.classList.add("is-empty");
-            $results.innerText = "Nothing could be found for “" + term + "”";
-        }
-
-    }
-    self.search = search;
-
-    initDOM();
-
-    // Fetches the search index
-
-    self.index = elasticlunr.Index.load(window.searchIndexData);
-    self.root.querySelector(".status").innerText = "Ready!";
-    self.root.classList.remove("is-loading");
-    search(self.input.value);
-}
-
-// lifted from rust-lang-nursery/mdBook 84d4063e4a60f0b0fc2058b9f100f91244d60f99
-// (MPL-2.0)
-function makeTeaser(body, searchterms) {
-    //
-    const results_options = {
-        teaser_word_count: 30,
-    };
-
-        // The strategy is as follows:
-        // First, assign a value to each word in the document:
-        //  Words that correspond to search terms (stemmer aware): 40
-        //  Normal words: 2
-        //  First word in a sentence: 8
-        // Then use a sliding window with a constant number of words and count the
-        // sum of the values of the words within the window. Then use the window that got the
-        // maximum sum. If there are multiple maximas, then get the last one.
-        // Enclose the terms in <em>.
-        var stemmed_searchterms = searchterms.map(function(w) {
-            return elasticlunr.stemmer(w.toLowerCase());
-        });
-        var searchterm_weight = 40;
-        var weighted = []; // contains elements of ["word", weight, index_in_document]
-        // split in sentences, then words
-        var sentences = body.toLowerCase().split('. ');
-        var index = 0;
-        var value = 0;
-        var searchterm_found = false;
-        for (var sentenceindex in sentences) {
-            var words = sentences[sentenceindex].split(' ');
-            value = 8;
-            for (var wordindex in words) {
-                var word = words[wordindex];
-                if (word.length > 0) {
-                    for (var searchtermindex in stemmed_searchterms) {
-                        if (elasticlunr.stemmer(word).startsWith(stemmed_searchterms[searchtermindex])) {
-                            value = searchterm_weight;
-                            searchterm_found = true;
-                        }
-                    };
-                    weighted.push([word, value, index]);
-                    value = 2;
-                }
-                index += word.length;
-                index += 1; // ' ' or '.' if last word in sentence
-            };
-            index += 1; // because we split at a two-char boundary '. '
-        };
-
-        if (weighted.length == 0) {
-            return body;
-        }
-
-        var window_weight = [];
-        var window_size = Math.min(weighted.length, results_options.teaser_word_count);
-
-        var cur_sum = 0;
-        for (var wordindex = 0; wordindex < window_size; wordindex++) {
-            cur_sum += weighted[wordindex][1];
-        };
-        window_weight.push(cur_sum);
-        for (var wordindex = 0; wordindex < weighted.length - window_size; wordindex++) {
-            cur_sum -= weighted[wordindex][1];
-            cur_sum += weighted[wordindex + window_size][1];
-            window_weight.push(cur_sum);
-        };
-
-        if (searchterm_found) {
-            var max_sum = 0;
-            var max_sum_window_index = 0;
-            // backwards
-            for (var i = window_weight.length - 1; i >= 0; i--) {
-                if (window_weight[i] > max_sum) {
-                    max_sum = window_weight[i];
-                    max_sum_window_index = i;
-                }
-            };
-        } else {
-            max_sum_window_index = 0;
-        }
-
-        // add <em/> around searchterms
-        var teaser_split = [];
-        var index = weighted[max_sum_window_index][2];
-        for (var i = max_sum_window_index; i < max_sum_window_index+window_size; i++) {
-            var word = weighted[i];
-            if (index < word[2]) {
-                // missing text from index to start of `word`
-                teaser_split.push(body.substring(index, word[2]));
-                index = word[2];
-            }
-            if (word[1] == searchterm_weight) {
-                teaser_split.push("<em>")
-            }
-            index = word[2] + word[0].length;
-            teaser_split.push(body.substring(word[2], index));
-            if (word[1] == searchterm_weight) {
-                teaser_split.push("</em>")
-            }
-        };
-
-        return teaser_split.join('');
-    }
diff --git a/doc/doc-support/styles/base.less b/doc/doc-support/styles/base.less
deleted file mode 100644
index 95e57d0a0448..000000000000
--- a/doc/doc-support/styles/base.less
+++ /dev/null
@@ -1,56 +0,0 @@
-@import "vendors/sdr-responsive/index";
-@import "vendors/normalize";
-@import "vendors/aardvarklegs/aal";
-
-@gutter: 1em;
-
-* {
-    box-sizing: border-box;
-}
-
-html, body {
-    width: 100%;
-    height: 100%;
-    margin: 0;
-    padding: 0;
-}
-
-body {
-	line-height: 1.7;
-	font-family: Helvetica, Arial, sans-serif;
-	padding: @gutter;
-}
-
-tt, code, kbd, samp, pre, span.command {
-	font-family: monospace;
-
-    // Without this slight adjustment, the monospaced text seems too smushed
-    // with the non-monospaced text.
-    padding-left: 0.4ex;
-    padding-right: 0.4ex;
-
-    // The monospace font often has a character height that's visually bigger 
-    // than the non-monospaced ones. This adjusts for that.
-    font-size: 0.9em;
-}
-
-span.command > strong {
-    font-weight: normal;
-}
-
-// Docbook peppers `<hr />` around. Let's skip them all.
-hr {
-	display: none;
-}
-
-// Less helper to remove the ability to select.
-// This is generally user-hostile, use sparingly.
-#no-select() {
-    -webkit-touch-callout: none;
-    -webkit-user-select: none;
-    -khtml-user-select: none;
-    -moz-user-select: none;
-    -ms-user-select: none;
-    user-select: none;
-    cursor: default;
-}
diff --git a/doc/doc-support/styles/callouts.less b/doc/doc-support/styles/callouts.less
deleted file mode 100644
index 28e788568b20..000000000000
--- a/doc/doc-support/styles/callouts.less
+++ /dev/null
@@ -1,80 +0,0 @@
-
-// Good page to test:
-// → .../sec-pkgs-dockerTools.html
-
-@callout-size: 18px;
-
-// Styles for the callout list.
-.calloutlist {
-	padding-left: @gutter;
-	padding-right: @gutter;
-	table {
-		@_callout-col: 2 * @callout-size;
-		td {
-			border: 0;
-			vertical-align: middle;
-		}
-		// The callout circles.
-		td:first-child {
-			min-height: @_callout-col;
-			width: @_callout-col;
-			max-width: @_callout-col;
-			min-width: @_callout-col;
-			padding: 0;
-			position: relative;
-			& a {
-				text-align: center;
-				position: absolute;
-				display: block;
-				top: 50%;
-				left: 0;
-				right: 0;
-				margin: auto;
-				transform: translateY(-50%);
-			}
-		}
-		td:last-child {
-			& > :last-child {
-				margin-bottom: 0;
-			}
-		}
-	}
-}
-
-.calloutlist table td img,
-.docbook .xref img[src^="images/callouts/"],
-.book .xref img[src^="images/callouts/"],
-.screen img,
-.programlisting img {
-    display: inline-block;
-    width: @callout-size;
-	height: @callout-size;
-	// This removes most of the weirdness from resizing the svg images.
-	border: 1px solid #000;
-	background: #000;
-	border-radius: 100%;
-}
-.docbook .xref img[src^="images/callouts/"],
-.book .xref img[src^="images/callouts/"] {
-	vertical-align: baseline;
-	position: relative;
-	top: 2px;
-}
-
-// Styles to fix the page horizontal scroll issues.
-
-// TODO : figure out a proper fix :/
-.calloutlist {
-	max-width: 100%; // FIXME
-	overflow: auto; // FIXME
-	//table {
-	//	td:last-child {
-	//		overflow: auto;
-	//		//@_padding: 1em;
-	//		//// This... is dirty.
-	//		//// This is because of a `pre` in the `td`. It breaks table width computation magic.
-	//		//max-width: calc(100vw - @_callout-col - @_padding - 2*@gutter);
-	//	}
-	//}
-}
-
diff --git a/doc/doc-support/styles/close.src.svg b/doc/doc-support/styles/close.src.svg
deleted file mode 100644
index bebc1b78bfb8..000000000000
--- a/doc/doc-support/styles/close.src.svg
+++ /dev/null
@@ -1,76 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<!-- Created with Inkscape (http://www.inkscape.org/) -->
-
-<svg
-   xmlns:dc="http://purl.org/dc/elements/1.1/"
-   xmlns:cc="http://creativecommons.org/ns#"
-   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
-   xmlns:svg="http://www.w3.org/2000/svg"
-   xmlns="http://www.w3.org/2000/svg"
-   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
-   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
-   width="100"
-   height="100"
-   viewBox="0 0 26.458333 26.458333"
-   version="1.1"
-   id="svg8"
-   inkscape:version="0.92.4 (5da689c313, 2019-01-14)"
-   sodipodi:docname="close.src.svg">
-  <defs
-     id="defs2" />
-  <sodipodi:namedview
-     id="base"
-     pagecolor="#ffffff"
-     bordercolor="#666666"
-     borderopacity="1.0"
-     inkscape:pageopacity="0.0"
-     inkscape:pageshadow="2"
-     inkscape:zoom="8"
-     inkscape:cx="36.386011"
-     inkscape:cy="37.496944"
-     inkscape:document-units="px"
-     inkscape:current-layer="layer1"
-     showgrid="true"
-     units="px"
-     showguides="true"
-     inkscape:guide-bbox="true"
-     inkscape:pagecheckerboard="true">
-    <inkscape:grid
-       type="xygrid"
-       id="grid838" />
-  </sodipodi:namedview>
-  <metadata
-     id="metadata5">
-    <rdf:RDF>
-      <cc:Work
-         rdf:about="">
-        <dc:format>image/svg+xml</dc:format>
-        <dc:type
-           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
-        <dc:title />
-      </cc:Work>
-    </rdf:RDF>
-  </metadata>
-  <g
-     inkscape:label="Layer 1"
-     inkscape:groupmode="layer"
-     id="layer1"
-     transform="translate(0,-270.54166)">
-    <g
-       id="g837"
-       transform="translate(-2.576409,-3.5000001e-6)">
-      <path
-         sodipodi:nodetypes="ccc"
-         inkscape:connector-curvature="0"
-         id="path815"
-         d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
-         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
-      <path
-         sodipodi:nodetypes="ccc"
-         inkscape:connector-curvature="0"
-         id="path815-6"
-         d="m 21.092471,278.48065 -5.290174,5.29018 5.290174,5.29018"
-         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
-    </g>
-  </g>
-</svg>
diff --git a/doc/doc-support/styles/close.svg b/doc/doc-support/styles/close.svg
deleted file mode 100644
index 536046332353..000000000000
--- a/doc/doc-support/styles/close.svg
+++ /dev/null
@@ -1,43 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<svg
-   xmlns:dc="http://purl.org/dc/elements/1.1/"
-   xmlns:cc="http://creativecommons.org/ns#"
-   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
-   xmlns:svg="http://www.w3.org/2000/svg"
-   xmlns="http://www.w3.org/2000/svg"
-   id="svg8"
-   version="1.1"
-   viewBox="0 0 26.458333 26.458333"
-   height="100"
-   width="100">
-  <defs
-     id="defs2" />
-  <metadata
-     id="metadata5">
-    <rdf:RDF>
-      <cc:Work
-         rdf:about="">
-        <dc:format>image/svg+xml</dc:format>
-        <dc:type
-           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
-        <dc:title></dc:title>
-      </cc:Work>
-    </rdf:RDF>
-  </metadata>
-  <g
-     transform="translate(0,-270.54166)"
-     id="layer1">
-    <g
-       transform="translate(-2.576409,-3.5000001e-6)"
-       id="g837">
-      <path
-         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
-         d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
-         id="path815" />
-      <path
-         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
-         d="m 21.092471,278.48065 -5.290174,5.29018 5.290174,5.29018"
-         id="path815-6" />
-    </g>
-  </g>
-</svg>
diff --git a/doc/doc-support/styles/colors.less b/doc/doc-support/styles/colors.less
deleted file mode 100644
index 22fa95babccf..000000000000
--- a/doc/doc-support/styles/colors.less
+++ /dev/null
@@ -1,7 +0,0 @@
-// NixOS logo colors
-@color-blue-dark: #5277C2;
-@color-blue-light: #7EBAE4;
-
-// Links
-@color-link: #08c;
-@color-link-active: #005580;
diff --git a/doc/doc-support/styles/docbook.less b/doc/doc-support/styles/docbook.less
deleted file mode 100644
index f8d1c65c2dae..000000000000
--- a/doc/doc-support/styles/docbook.less
+++ /dev/null
@@ -1,61 +0,0 @@
-//
-// Global styles
-//
-
-// Code
-
-pre {
-	max-width: 100%;
-	overflow-y: auto;
-}
-
-code.literal, code.varname {
-	//background-color: #dcdcdc;
-}
-
-.screen,
-.programlisting {
-	//margin-left: -2.5em;
-	//border-radius: .5em;
-	padding-left: 1em;
-	padding-top: .5em;
-	padding-bottom: .5em;
-	padding-right: .5em;
-}
-
-// <nixpkgs-doc/chap-quick-start.html> for a good example
-// The `$` prompts are not selected, neither are they added to the clipboard on
-// copy, allowing easier copy/pasting.
-.prompt {
-	#no-select();
-}
-
-// Chapters
-
-.book > .chapter {
-	@size: 3em;
-	margin-top: @size;
-	margin-bottom: @size;
-	padding-bottom: @size;
-	padding-top: 0;
-	position: relative;
-	border-bottom: 2px solid @color-blue-dark;
-}
-
-.chapter h1.title {
-	margin-bottom: 0;
-}
-
-//.chapter > .titlepage {
-//	background: #fff;
-//	position: sticky;
-//	top: 0;
-//}
-
-// Layout specifics
-
-.navfooter {
-    * {
-        border: 0;
-    }
-}
diff --git a/doc/doc-support/styles/float-toc.less b/doc/doc-support/styles/float-toc.less
deleted file mode 100644
index 68af8dc8e598..000000000000
--- a/doc/doc-support/styles/float-toc.less
+++ /dev/null
@@ -1,120 +0,0 @@
-// Good defaults.
-@toc-side: left;
-@toc-size: 33; // Percent of the width of the screen. NO units.
-@toc-max-width: @toc-size/100 * @screen-lg;
-
-@__toc-vw: @toc-size * 1vw;
-
-// Enables only where it makes sense.
-#screen-sm-min({
-	// Floated TOC with scrollspy
-	#global_toc {
-		@_indent: @gutter/2;
-		@_color: #eee;
-		@_active: darken(@_color, 10%);
-		@_current: @color-blue-light;
-
-		position: fixed;
-		top: @header-height;
-		@{toc-side}: 0;
-		bottom: 0;
-		background: @_color;
-		overflow: auto;
-
-        .toc > p {
-            display: none;
-        }
-
-        span.current-page {
-            font-weight: bold;
-        }
-
-        li:not(.current-section) ul {
-            display: none;
-        }
-
-        ul, li {
-            list-style-type: none;
-            margin: 0;
-            padding: 0;
-        }
-
-		a {
-			display: block;
-		}
-
-        // // Gumshoe-operated single-page doc TOC.
-		// dl > dd {
-		// 	display: none;
-		// 	&.is-open {
-		// 		display: block;
-		// 	}
-		// }
-
-        ul,
-		dl > dt {
-			margin-top: 0;
-			margin-bottom: 0;
-			a {
-				line-height: 2.5;
-			}
-		}
-		dl {
-			margin-left: -@gutter;
-			margin-right: -@gutter;
-		}
-		dl > dd {
-			padding-left: @gutter;
-			padding-right: @gutter;
-		}
-
-        // Links have padding
-        ul > li,
-		dl > dt {
-			a {
-				padding-left: @gutter;
-				padding-right: @gutter;
-			}
-		}
-
-        li.current-section,
-		dl > dd > dl {
-			border-left: @_indent solid @_active;
-		}
-        // This doesn't play well with single-sub-chapter categories.
-        // It looks weirdly broken while it isn't
-        // li .current-page {
-        //     border-left-color: @color-blue-light;
-        // }
-		.active {
-			background: @_active;
-		}
-	}
-
-	body.with-javascript {
-		padding-@{toc-side}: calc(@__toc-vw + @gutter * 1);
-	}
-
-	#global_toc {
-		width: @__toc-vw;
-	}
-
-	body.with-javascript {
-        //.book,
-        .section,
-        .chapter {
-            & > .toc {
-                display: none;
-            }
-        }
-	}
-});
-#screen-lg-min({
-	body.with-javascript {
-		padding-@{toc-side}: calc(@toc-max-width + @gutter * 1);
-		max-width: @screen-lg;
-	}
-	#global_toc {
-		width: @toc-max-width;
-	}
-});
diff --git a/doc/doc-support/styles/header.less b/doc/doc-support/styles/header.less
deleted file mode 100644
index 48569edd9483..000000000000
--- a/doc/doc-support/styles/header.less
+++ /dev/null
@@ -1,178 +0,0 @@
-@header-height: 3rem;
-
-html > body {
-    padding-top: @header-height + @gutter;
-}
-
-// Turns the navigation header into a header bar.
-.navheader {
-    @_action-size: @header-height - @gutter;
-    background: @color-blue-dark;
-    color: #fff;
-    box-shadow: 0px 3px rgba(100,100,100, 0.3);
-    padding: 0;
-    padding-left: 1rem;
-    padding-right: 0.5rem;
-
-    table, tr, td, th {
-        border: 0;
-        padding: 0;
-        margin: 0;
-        width: auto;
-    }
-
-    &, tbody, tr {
-        display: flex;
-    }
-
-    table {
-        flex-grow: 1;
-    }
-
-    tr:first-child th {
-        padding-right: @gutter;
-        max-height: @header-height;
-        overflow: hidden;
-        text-align: left;
-    }
-
-    * {
-        display: inline-block;
-        vertical-align: middle;
-        align-items: center;
-    }
-
-    a, a:active, a:focus, a:visited {
-        color: inherit;
-    }
-
-    tr:first-child {
-        flex-grow: 1;
-    }
-
-    // prev/next links are unwieldy
-    tr:last-child {
-        // Hides &nbsp;
-        td[align] {
-            font-size: 0;
-        }
-        th[align=center] {
-            display: none;
-        }
-        td[align=left] a {
-            #svg-right-arrow();
-            transform: rotate(180deg);
-        }
-        td[align=center] a {
-            #svg-up-arrow();
-        }
-        td[align=right] a {
-            #svg-right-arrow();
-        }
-    }
-
-    td {
-        button {
-            color: inherit;
-            background: transparent;
-            border: 0;
-            padding: 0;
-            margin: 0;
-            font: inherit;
-        }
-        // Icon button type elements
-        a, button {
-            outline: 0;
-            &:active, &:focus {
-                outline: 1px solid rgba(255, 255, 255, 0.5);
-            }
-            text-align: center;
-            display: inline-block;
-            min-width: @_action-size;
-            padding-left: @gutter/2;
-            padding-right: @gutter/2;
-            height: @_action-size;
-            line-height: @_action-size;
-            &::before {
-                display: inline-block;
-                font-size: 1rem;
-                font-weight: bold;
-                padding-left: @gutter/2;
-                padding-right: @gutter/2;
-            }
-            background-repeat: no-repeat;
-            background-size: contain;
-            background-position: center center;
-        }
-    }
-
-
-    h1, h2, table {
-        font-size: inherit;
-        margin: 0;
-        line-height: @header-height;
-    }
-    h2 {
-        font-weight: normal;
-        font-style: italic;
-    }
-
-    height: @header-height;
-
-    z-index: 10;
-    position: fixed;
-    top: 0;
-    left: 0;
-    right: 0;
-
-    // NixOS logo for the header
-    &::before {
-        content: "";
-        display: inline-block;
-        height: @header-height;
-        width: @header-height  * 0.6;
-        min-width: @header-height  * 0.6;
-        #svg-logo();
-        background-repeat: no-repeat;
-        background-size: contain;
-        background-position: center center;
-        margin-right: 1.2ex;
-    }
-
-    // Docbook is "messy" and adds a <hr /> to separate stuff. Hide them.
-    hr { display: none; }
-
-    // Our custom search button
-    .search-engine button {
-        overflow: hidden;
-        text-indent: -999px;
-        #svg-search();
-        .with-search & {
-            #svg-close();
-        }
-    }
-}
-
-// These styles make the anchor links behave as expected considering
-// there is an omnipresent header that breaks scrolling.
-#__fix_links()  {
-    //display: inline-block;
-    //top: -1.4 * @header-height;
-    //position: relative;
-    padding-top: 1.9 * @header-height;
-    margin-top: -1.9 * @header-height;
-    display: inline-block;
-}
-
-.book, .section, .chapter {
-    h1, h2, h3, h4, h5, h6 {
-        a:first-child {
-            #__fix_links();
-        }
-    }
-    .programlisting, .screen {
-        a {
-            #__fix_links();
-        }
-    }
-}
diff --git a/doc/doc-support/styles/hljs/hljs-mono-blue.less b/doc/doc-support/styles/hljs/hljs-mono-blue.less
deleted file mode 100644
index 884c97c7673f..000000000000
--- a/doc/doc-support/styles/hljs/hljs-mono-blue.less
+++ /dev/null
@@ -1,59 +0,0 @@
-/*
-  Five-color theme from a single blue hue.
-*/
-.hljs {
-  display: block;
-  overflow-x: auto;
-  padding: 0.5em;
-  background: #eaeef3;
-}
-
-.hljs {
-  color: #00193a;
-}
-
-.hljs-keyword,
-.hljs-selector-tag,
-.hljs-title,
-.hljs-section,
-.hljs-doctag,
-.hljs-name,
-.hljs-strong {
-  font-weight: bold;
-}
-
-.hljs-comment {
-  color: #738191;
-}
-
-.hljs-string,
-.hljs-title,
-.hljs-section,
-.hljs-built_in,
-.hljs-literal,
-.hljs-type,
-.hljs-addition,
-.hljs-tag,
-.hljs-quote,
-.hljs-name,
-.hljs-selector-id,
-.hljs-selector-class {
-  color: #0048ab;
-}
-
-.hljs-meta,
-.hljs-subst,
-.hljs-symbol,
-.hljs-regexp,
-.hljs-attribute,
-.hljs-deletion,
-.hljs-variable,
-.hljs-template-variable,
-.hljs-link,
-.hljs-bullet {
-  color: #4c81c9;
-}
-
-.hljs-emphasis {
-  font-style: italic;
-}
diff --git a/doc/doc-support/styles/hljs/index.less b/doc/doc-support/styles/hljs/index.less
deleted file mode 100644
index a4f3f2ac7478..000000000000
--- a/doc/doc-support/styles/hljs/index.less
+++ /dev/null
@@ -1 +0,0 @@
-@import "hljs-mono-blue";
diff --git a/doc/doc-support/styles/hljs/test.less b/doc/doc-support/styles/hljs/test.less
deleted file mode 100644
index 6a27e3682a86..000000000000
--- a/doc/doc-support/styles/hljs/test.less
+++ /dev/null
@@ -1,48 +0,0 @@
-.screen,
-.programlisting {
-	color: #ffffff;
-	background-color: #282c34;
-}
-
-.hljs-keyword,
-.hljs-selector-tag,
-.hljs-title,
-.hljs-section,
-.hljs-doctag,
-.hljs-name,
-.hljs-attr,
-.hljs-strong {
-	color: #c5a5c5;
-}
-
-.hljs-string,
-.hljs-title,
-.hljs-section,
-.hljs-built_in,
-.hljs-literal,
-.hljs-type,
-.hljs-addition,
-.hljs-tag,
-.hljs-quote,
-.hljs-name,
-.hljs-selector-id,
-.hljs-selector-class {
-	color: #9bc977;
-}
-
-.hljs-meta,
-.hljs-subst,
-.hljs-symbol,
-.hljs-regexp,
-.hljs-attribute,
-.hljs-deletion,
-.hljs-variable,
-.hljs-template-variable,
-.hljs-link,
-.hljs-bullet {
-	color: #4c81c9;
-}
-
-.hljs-emphasis {
-	font-style: italic;
-}
diff --git a/doc/doc-support/styles/index.less b/doc/doc-support/styles/index.less
deleted file mode 100644
index 074acbed7934..000000000000
--- a/doc/doc-support/styles/index.less
+++ /dev/null
@@ -1,21 +0,0 @@
-// The index contains only imports and overriden configuration variables.
-
-// Base and resets
-@import "base";
-
-// SVG icons
-@import "svg";
-
-// Theme specifics
-@import "hljs/index";
-@import "theme";
-
-// Basic layouting
-@import "callouts";
-@import "docbook";
-@import "search";
-@import "toc";
-@import "header";
-
-// Float TOC module
-@import "float-toc";
diff --git a/doc/doc-support/styles/logo.svg b/doc/doc-support/styles/logo.svg
deleted file mode 100644
index c026b4e65f6e..000000000000
--- a/doc/doc-support/styles/logo.svg
+++ /dev/null
@@ -1 +0,0 @@
-<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 45.388 39.375"><defs><linearGradient id="c"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".232" stop-color="#fff"/><stop offset="1" stop-color="#fff"/></linearGradient><linearGradient id="b"><stop offset="0" stop-color="#699ad7"/><stop offset=".243" stop-color="#7eb1dd"/><stop offset="1" stop-color="#7ebae4"/></linearGradient><linearGradient id="a"><stop offset="0" stop-color="#415e9a"/><stop offset=".232" stop-color="#4a6baf"/><stop offset="1" stop-color="#5277c3"/></linearGradient><linearGradient y2="880.377" x2="-414.387" y1="782.336" x1="-584.199" gradientTransform="translate(864.696 -1491.34)" gradientUnits="userSpaceOnUse" id="e" xlink:href="#c"/><linearGradient y2="460.518" x2="389.576" y1="351.411" x1="200.597" gradientTransform="translate(210.82 -765.276)" gradientUnits="userSpaceOnUse" id="d" xlink:href="#c"/></defs><g transform="matrix(.09049 0 0 .09049 -14.16 84.455)" stroke-width="11.051"><g transform="rotate(-60 226.358 -449.372)"><path d="M449.719-420.513l122.197 211.675-56.157.527-32.624-56.87-32.857 56.566-27.902-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="f" fill="url(#d)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/></g><path style="isolation:auto;mix-blend-mode:normal" d="M309.549-710.388l122.197 211.675-56.157.527-32.624-56.87-32.856 56.566-27.903-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="g" color="#000" overflow="visible" fill="url(#e)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/><use height="100%" width="100%" transform="rotate(60 728.236 -692.24)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(180 477.504 -570.819)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(120 407.34 -716.084)" xlink:href="#g"/><use height="100%" width="100%" transform="rotate(-120 407.288 -715.87)" xlink:href="#g"/></g></svg>
\ No newline at end of file
diff --git a/doc/doc-support/styles/nixos.svg b/doc/doc-support/styles/nixos.svg
deleted file mode 100644
index 61ec25f3a0b7..000000000000
--- a/doc/doc-support/styles/nixos.svg
+++ /dev/null
@@ -1 +0,0 @@
-<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 45.388 39.375"><defs><linearGradient id="c"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".232" stop-color="#fff"/><stop offset="1" stop-color="#fff"/></linearGradient><linearGradient id="b"><stop offset="0" stop-color="#699ad7"/><stop offset=".243" stop-color="#7eb1dd"/><stop offset="1" stop-color="#7ebae4"/></linearGradient><linearGradient id="a"><stop offset="0" stop-color="#415e9a"/><stop offset=".232" stop-color="#4a6baf"/><stop offset="1" stop-color="#5277c3"/></linearGradient><linearGradient y2="880.377" x2="-414.387" y1="782.336" x1="-584.199" gradientTransform="translate(864.696 -1491.34)" gradientUnits="userSpaceOnUse" id="e" xlink:href="#c"/><linearGradient y2="460.518" x2="389.576" y1="351.411" x1="200.597" gradientTransform="translate(210.82 -765.276)" gradientUnits="userSpaceOnUse" id="d" xlink:href="#c"/></defs><g transform="matrix(.09049 0 0 .09049 -14.16 84.455)" stroke-width="11.051"><g transform="rotate(-60 226.358 -449.372)"><path d="M449.719-420.513l122.197 211.675-56.157.527-32.624-56.87-32.857 56.566-27.902-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="f" fill="url(#d)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/></g><path style="isolation:auto;mix-blend-mode:normal" d="M309.549-710.388l122.197 211.675-56.157.527-32.624-56.87-32.856 56.566-27.903-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="g" color="#000" overflow="visible" fill="url(#e)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/><use height="100%" width="100%" transform="rotate(60 728.236 -692.24)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(180 477.504 -570.819)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(120 407.34 -716.084)" xlink:href="#g"/><use height="100%" width="100%" transform="rotate(-120 407.288 -715.87)" xlink:href="#g"/></g></svg>
diff --git a/doc/doc-support/styles/right-arrow.src.svg b/doc/doc-support/styles/right-arrow.src.svg
deleted file mode 100644
index 6ab396329098..000000000000
--- a/doc/doc-support/styles/right-arrow.src.svg
+++ /dev/null
@@ -1,66 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<!-- Created with Inkscape (http://www.inkscape.org/) -->
-
-<svg
-   xmlns:dc="http://purl.org/dc/elements/1.1/"
-   xmlns:cc="http://creativecommons.org/ns#"
-   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
-   xmlns:svg="http://www.w3.org/2000/svg"
-   xmlns="http://www.w3.org/2000/svg"
-   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
-   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
-   width="100"
-   height="100"
-   viewBox="0 0 26.458333 26.458333"
-   version="1.1"
-   id="svg8"
-   inkscape:version="0.92.4 (5da689c313, 2019-01-14)"
-   sodipodi:docname="right-arrow.src.svg">
-  <defs
-     id="defs2" />
-  <sodipodi:namedview
-     id="base"
-     pagecolor="#ffffff"
-     bordercolor="#666666"
-     borderopacity="1.0"
-     inkscape:pageopacity="0.0"
-     inkscape:pageshadow="2"
-     inkscape:zoom="8"
-     inkscape:cx="58.448511"
-     inkscape:cy="37.496944"
-     inkscape:document-units="px"
-     inkscape:current-layer="layer1"
-     showgrid="true"
-     units="px"
-     showguides="true"
-     inkscape:guide-bbox="true"
-     inkscape:pagecheckerboard="true">
-    <inkscape:grid
-       type="xygrid"
-       id="grid838" />
-  </sodipodi:namedview>
-  <metadata
-     id="metadata5">
-    <rdf:RDF>
-      <cc:Work
-         rdf:about="">
-        <dc:format>image/svg+xml</dc:format>
-        <dc:type
-           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
-        <dc:title></dc:title>
-      </cc:Work>
-    </rdf:RDF>
-  </metadata>
-  <g
-     inkscape:label="Layer 1"
-     inkscape:groupmode="layer"
-     id="layer1"
-     transform="translate(0,-270.54166)">
-    <path
-       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
-       d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
-       id="path815"
-       inkscape:connector-curvature="0"
-       sodipodi:nodetypes="ccc" />
-  </g>
-</svg>
diff --git a/doc/doc-support/styles/right-arrow.svg b/doc/doc-support/styles/right-arrow.svg
deleted file mode 100644
index d79eb2836617..000000000000
--- a/doc/doc-support/styles/right-arrow.svg
+++ /dev/null
@@ -1,35 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<svg
-   xmlns:dc="http://purl.org/dc/elements/1.1/"
-   xmlns:cc="http://creativecommons.org/ns#"
-   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
-   xmlns:svg="http://www.w3.org/2000/svg"
-   xmlns="http://www.w3.org/2000/svg"
-   id="svg8"
-   version="1.1"
-   viewBox="0 0 26.458333 26.458333"
-   height="100"
-   width="100">
-  <defs
-     id="defs2" />
-  <metadata
-     id="metadata5">
-    <rdf:RDF>
-      <cc:Work
-         rdf:about="">
-        <dc:format>image/svg+xml</dc:format>
-        <dc:type
-           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
-        <dc:title></dc:title>
-      </cc:Work>
-    </rdf:RDF>
-  </metadata>
-  <g
-     transform="translate(0,-270.54166)"
-     id="layer1">
-    <path
-       id="path815"
-       d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
-       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
-  </g>
-</svg>
diff --git a/doc/doc-support/styles/search.less b/doc/doc-support/styles/search.less
deleted file mode 100644
index 96cbab56a6d3..000000000000
--- a/doc/doc-support/styles/search.less
+++ /dev/null
@@ -1,96 +0,0 @@
-// ugh... I don't like removing the body's scrollbar as this also scrolls the
-// user up. Though this fixes the sure-to-be-annoying "double scrollbars" issue.
-body.with-search {
-    overflow-y: hidden;
-}
-
-#search-engine {
-    background: #fff;
-    padding: @gutter;
-    position: fixed;
-    top: @header-height;
-    left: 0;
-    right: 0;
-    bottom: 0;
-    overflow-y: auto;
-
-    // The global TOC is later in the DOM.
-    // This ensures the search is on top of the TOC.
-    z-index: 10;
-
-    // Text shown when there are no results.
-    .is-empty {
-        text-align: center;
-        font-style: italic;
-    }
-
-    // Results list
-    .results {
-        ul {
-            margin: 0;
-            margin-left: -@gutter;
-            margin-right: -@gutter;
-        }
-
-        li {
-            position: relative;
-            list-style-type: none;
-            margin: 0;
-            padding: 0;
-            padding-top:    @gutter;
-            padding-bottom: @gutter;
-            padding-left: @gutter;
-            padding-right: @gutter;
-            &:not(:last-child) {
-                &::after {
-                    content: "";
-                    display: block;
-                    border-top: 1px solid rgba(0, 0, 0, 0.6);
-                    position: absolute;
-                    bottom: 0;
-                    left: @gutter;
-                    right: @gutter;
-                }
-            }
-
-            &:hover {
-                cursor: pointer;
-                background-color: lighten(#7EBAE4, 22%);
-            }
-
-            a {
-                font-weight: bold;
-                display: block;
-            }
-
-            // We know there's only one <p>, so it's safe to make
-            // this a larger selector.
-            p {
-                margin-bottom: 0;
-            }
-        }
-        em {
-            @_overlap: 0.3rem;
-            font-style: italic;
-            background-color: lighten(#7EBAE4, 17%);
-            padding-left:  @_overlap;
-            padding-right: @_overlap;
-            margin-left:  -@_overlap;
-            margin-right: -@_overlap;
-        }
-    }
-
-    input {
-        display: block;
-        width: 100%;
-        padding-left:@gutter/2;
-        padding-right:@gutter/2;
-    }
-
-    &:not(.is-loading) .status {
-        display: none;
-    }
-    &.is-loading > * {
-        opacity: 0.5
-    }
-}
diff --git a/doc/doc-support/styles/search.svg b/doc/doc-support/styles/search.svg
deleted file mode 100644
index 9dc81deef28a..000000000000
--- a/doc/doc-support/styles/search.svg
+++ /dev/null
@@ -1 +0,0 @@
-<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 100 100" fill="#ffffff"><g><g><g><g><path d="M69.902,72.704L58.967,61.769c-2.997,1.961-6.579,3.111-10.444,3.111c-10.539,0-19.062-8.542-19.062-19.081 c0-10.519,8.522-19.061,19.062-19.061c10.521,0,19.06,8.542,19.06,19.061c0,3.679-1.036,7.107-2.828,10.011l11.013,11.011 c0.583,0.567,0.094,1.981-1.076,3.148l-1.64,1.644C71.882,72.78,70.468,73.269,69.902,72.704z M61.249,45.799 c0-7.033-5.695-12.727-12.727-12.727c-7.033,0-12.745,5.694-12.745,12.727c0,7.033,5.712,12.745,12.745,12.745 C55.554,58.544,61.249,52.833,61.249,45.799z"></path></g></g></g></g></svg>
diff --git a/doc/doc-support/styles/svg.less b/doc/doc-support/styles/svg.less
deleted file mode 100644
index 07c389b43312..000000000000
--- a/doc/doc-support/styles/svg.less
+++ /dev/null
@@ -1,34 +0,0 @@
-// Quick notes about adding images:
-// This uses an external pipeline in default.nix to replace the @SVG_* tokens
-// with files from this directory with their name uppercased.
-
-#svg(@svg) {
-    // ugh, that's an ugly hack... but escape() apparently doesn't deal well with percent signs.
-    @_data: replace(escape(@svg), "%", "PERCENT");
-    background-image: replace(~"url('data:image/svg+xml;utf8,@{_data}')", "PERCENT", "%");
-}
-
-#svg-logo() {
-    // The NixOS logo, in white.
-    #svg(@SVG_LOGO);
-}
-
-#svg-search() {
-    // https://thenounproject.com/search/?q=15028&i=15028
-    // Public domain (CC0)
-    #svg(@SVG_SEARCH);
-}
-
-#svg-close() {
-    // Made by samueldr. Made available under the documentation and the repository license.
-    #svg(@SVG_CLOSE);
-}
-
-#svg-right-arrow() {
-    // Made by samueldr. Made available under the documentation and the repository license.
-    #svg(@SVG_RIGHT_ARROW);
-}
-#svg-up-arrow() {
-    // Made by samueldr. Made available under the documentation and the repository license.
-    #svg(@SVG_UP_ARROW);
-}
diff --git a/doc/doc-support/styles/theme.less b/doc/doc-support/styles/theme.less
deleted file mode 100644
index f2e513c75f51..000000000000
--- a/doc/doc-support/styles/theme.less
+++ /dev/null
@@ -1,15 +0,0 @@
-@import "colors";
-
-@aal-font-size: 17px;
-
-a {
-	color: @color-link;
-	text-decoration: none;
-	&:hover, &:active {
-		outline: 0;
-	}
-	&:focus, &:hover {
-		color: @color-link-active;
-		text-decoration: underline;
-	}
-}
diff --git a/doc/doc-support/styles/toc.less b/doc/doc-support/styles/toc.less
deleted file mode 100644
index 92653ad55f52..000000000000
--- a/doc/doc-support/styles/toc.less
+++ /dev/null
@@ -1,24 +0,0 @@
-// Hides part of the TOC not in scope for multi-page output.
-// This will be useful only when the global toc JS will not work.
-
-.section,
-.chapter {
-    // Hides sections not in scope
-    & > .toc ul.toc {
-        & li:not(.current-section) > ul,
-        & > li > ul > li:not(.current-section) {
-            display: none;
-        }
-    }
-
-    // Shows current page as bold
-    span.current-page {
-        font-weight: bold;
-    }
-}
-
-// Hides uselessly duplicated sub-toc.
-// Ideally it would not be in the output.
-body.with-javascript .chapter > .toc {
-    display: none;
-}
diff --git a/doc/doc-support/styles/up-arrow.src.svg b/doc/doc-support/styles/up-arrow.src.svg
deleted file mode 100644
index 274430b6bb99..000000000000
--- a/doc/doc-support/styles/up-arrow.src.svg
+++ /dev/null
@@ -1,73 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<!-- Created with Inkscape (http://www.inkscape.org/) -->
-
-<svg
-   xmlns:dc="http://purl.org/dc/elements/1.1/"
-   xmlns:cc="http://creativecommons.org/ns#"
-   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
-   xmlns:svg="http://www.w3.org/2000/svg"
-   xmlns="http://www.w3.org/2000/svg"
-   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
-   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
-   width="100"
-   height="100"
-   viewBox="0 0 26.458333 26.458333"
-   version="1.1"
-   id="svg8"
-   inkscape:version="0.92.4 (5da689c313, 2019-01-14)"
-   sodipodi:docname="up-arrow.src.svg">
-  <defs
-     id="defs2" />
-  <sodipodi:namedview
-     id="base"
-     pagecolor="#ffffff"
-     bordercolor="#666666"
-     borderopacity="1.0"
-     inkscape:pageopacity="0.0"
-     inkscape:pageshadow="2"
-     inkscape:zoom="8"
-     inkscape:cx="36.386011"
-     inkscape:cy="37.496944"
-     inkscape:document-units="px"
-     inkscape:current-layer="layer1"
-     showgrid="true"
-     units="px"
-     showguides="true"
-     inkscape:guide-bbox="true"
-     inkscape:pagecheckerboard="true">
-    <inkscape:grid
-       type="xygrid"
-       id="grid838" />
-    <sodipodi:guide
-       position="0,13.229166"
-       orientation="0,1"
-       id="guide926"
-       inkscape:locked="false"
-       inkscape:label=""
-       inkscape:color="rgb(0,0,255)" />
-  </sodipodi:namedview>
-  <metadata
-     id="metadata5">
-    <rdf:RDF>
-      <cc:Work
-         rdf:about="">
-        <dc:format>image/svg+xml</dc:format>
-        <dc:type
-           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
-        <dc:title></dc:title>
-      </cc:Work>
-    </rdf:RDF>
-  </metadata>
-  <g
-     inkscape:label="Layer 1"
-     inkscape:groupmode="layer"
-     id="layer1"
-     transform="translate(0,-270.54166)">
-    <path
-       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
-       d="m 7.9389865,283.77083 5.2901805,-5.29017 5.29018,5.29017"
-       id="path815-3"
-       inkscape:connector-curvature="0"
-       sodipodi:nodetypes="ccc" />
-  </g>
-</svg>
diff --git a/doc/doc-support/styles/up-arrow.svg b/doc/doc-support/styles/up-arrow.svg
deleted file mode 100644
index c7897853d540..000000000000
--- a/doc/doc-support/styles/up-arrow.svg
+++ /dev/null
@@ -1,35 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<svg
-   xmlns:dc="http://purl.org/dc/elements/1.1/"
-   xmlns:cc="http://creativecommons.org/ns#"
-   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
-   xmlns:svg="http://www.w3.org/2000/svg"
-   xmlns="http://www.w3.org/2000/svg"
-   id="svg8"
-   version="1.1"
-   viewBox="0 0 26.458333 26.458333"
-   height="100"
-   width="100">
-  <defs
-     id="defs2" />
-  <metadata
-     id="metadata5">
-    <rdf:RDF>
-      <cc:Work
-         rdf:about="">
-        <dc:format>image/svg+xml</dc:format>
-        <dc:type
-           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
-        <dc:title></dc:title>
-      </cc:Work>
-    </rdf:RDF>
-  </metadata>
-  <g
-     transform="translate(0,-270.54166)"
-     id="layer1">
-    <path
-       id="path815-3"
-       d="m 7.9389865,283.77083 5.2901805,-5.29017 5.29018,5.29017"
-       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
-  </g>
-</svg>
diff --git a/doc/doc-support/styles/vendors/aardvarklegs/aal.less b/doc/doc-support/styles/vendors/aardvarklegs/aal.less
deleted file mode 100644
index d58959402d4d..000000000000
--- a/doc/doc-support/styles/vendors/aardvarklegs/aal.less
+++ /dev/null
@@ -1,103 +0,0 @@
-// aardvark.legs by Anatoli Papirovski - http://fecklessmind.com/
-// Licensed under the MIT license. http://www.opensource.org/licenses/mit-license.php
-// URL: http://aardvark.fecklessmind.com/aal.css.txt
-
-@aal-font-size: 14px;
-
-// Reset first. Modified version of Eric Meyer and Paul Chaplin reset 
-// from http://meyerweb.com/eric/tools/css/reset/ 
-html, body, div, span, applet, object, iframe,
-h1, h2, h3, h4, h5, h6, p, blockquote, pre,
-a, abbr, acronym, address, big, cite, code,
-del, dfn, em, font, img, ins, kbd, q, s, samp,
-small, strike, strong, sub, sup, tt, var,
-b, u, i, center,
-dl, dt, dd, ol, ul, li,
-fieldset, form, label, legend,
-table, caption, tbody, tfoot, thead, tr, th, td,
-header, nav, section, article, aside, footer
-{border: 0; margin: 0; outline: 0; padding: 0; background: transparent; vertical-align: baseline;}
-
-blockquote, q {quotes: none;}
-blockquote:before,blockquote:after,q:before,q:after {content: ''; content: none;}
-
-header, nav, section, article, aside, footer {display: block;}
-
-// Basic styles
-body {background: #fff; color: #000; font: .75em/1.5em Helvetica, Arial, "Liberation Sans", "Bitstream Vera Sans", sans-serif;}
-
-html, html>body {font-size: @aal-font-size;}
-
-img {display: inline-block; vertical-align: bottom;}
-
-h1,h2,h3,h4,h5,h6,strong,b,dt,th {font-weight: 700;}
-address,cite,em,i,caption,dfn,var {font-style: italic;}
-
-h1 {margin: 0 0 0.75em; font-size: 2em;}
-h2 {margin: 0 0 1em; font-size: 1.5em;}
-h3 {margin: 0 0 1.286em; font-size: 1.167em;}
-h4 {margin: 0 0 1.5em; font-size: 1em;}
-h5 {margin: 0 0 1.8em; font-size: .834em;}
-h6 {margin: 0 0 2em; font-size: .75em;}
-
-p,ul,ol,dl,blockquote,pre {margin: 0 0 1.5em;}
-
-li ul,li ol {margin: 0;}
-ul {list-style: outside disc;}
-ol {list-style: outside decimal;}
-li {margin: 0 0 0 2em;}
-dd {padding-left: 1.5em;}
-blockquote {padding: 0 1.5em;}
-
-a {text-decoration: underline;}
-a:hover {text-decoration: none;}
-abbr,acronym {border-bottom: 1px dotted; cursor: help;}
-del {text-decoration: line-through;}
-ins {text-decoration: overline;}
-sub {font-size: .834em; line-height: 1em; vertical-align: sub;}
-sup {font-size: .834em; line-height: 1em; vertical-align: super;}
-
-tt,code,kbd,samp,pre {font-size: 1em; font-family: "Courier New", Courier, monospace;}
-
-// Table styles
-table {border-collapse: collapse; border-spacing: 0; margin: 0 0 1.5em;}
-caption {text-align: left;}
-th, td {padding: .25em .5em;}
-tbody td, tbody th {border: 1px solid #000;}
-tfoot {font-style: italic;}
-
-// Form styles
-// FIXME : em sizes instead of px.
-// FIXME : less mixins.
-fieldset {clear: both;}
-legend {padding: 0 0 1.286em; font-size: 1.167em; font-weight: 700;}
-fieldset fieldset legend {padding: 0 0 1.5em; font-size: 1em;}
-* html legend {margin-left: -7px;}
-*+html legend {margin-left: -7px;}
-
-form .field, form .buttons {clear: both; margin: 0 0 1.5em;}
-form .field label {display: block;}
-form ul.fields li {list-style-type: none; margin: 0;}
-form ul.inline li, form ul.inline label {display: inline;}
-form ul.inline li {padding: 0 .75em 0 0;}
-
-input.radio, input.checkbox {vertical-align: top;}
-label, button, input.submit, input.image {cursor: pointer;}
-* html input.radio, * html input.checkbox {vertical-align: middle;}
-*+html input.radio, *+html input.checkbox {vertical-align: middle;}
-
-textarea {overflow: auto;}
-input.text, input.password, textarea, select {margin: 0; font: 1em/1.3 Helvetica, Arial, "Liberation Sans", "Bitstream Vera Sans", sans-serif; vertical-align: baseline;}
-input.text, input.password, textarea         {border: 1px solid #444; border-bottom-color: #666; border-right-color: #666; padding: 2px;}
-
-* html button {margin: 0 .34em 0 0;}
-*+html button {margin: 0 .34em 0 0;}
-
-form.horizontal .field       {padding-left: 150px;}
-form.horizontal .field label {display: inline; float: left; width: 140px; margin-left: -150px;}
-
-// Useful classes
-// FIXME : less mixins.
-// FIXME : Good responsive defaults.
-img.left  {display: inline; float: left; margin: 0 1.5em .75em 0;}
-img.right {display: inline; float: right; margin: 0 0 .75em .75em;}
diff --git a/doc/doc-support/styles/vendors/normalize.less b/doc/doc-support/styles/vendors/normalize.less
deleted file mode 100644
index e70ffc56222c..000000000000
--- a/doc/doc-support/styles/vendors/normalize.less
+++ /dev/null
@@ -1,420 +0,0 @@
-/*! normalize.css v4.1.1 | MIT License | github.com/necolas/normalize.css */
-
-/**
- * 1. Change the default font family in all browsers (opinionated).
- * 2. Prevent adjustments of font size after orientation changes in IE and iOS.
- */
-
-html {
-  font-family: sans-serif; /* 1 */
-  -ms-text-size-adjust: 100%; /* 2 */
-  -webkit-text-size-adjust: 100%; /* 2 */
-}
-
-/**
- * Remove the margin in all browsers (opinionated).
- */
-
-body {
-  margin: 0;
-}
-
-/* HTML5 display definitions
-   ========================================================================== */
-
-/**
- * Add the correct display in IE 9-.
- * 1. Add the correct display in Edge, IE, and Firefox.
- * 2. Add the correct display in IE.
- */
-
-article,
-aside,
-details, /* 1 */
-figcaption,
-figure,
-footer,
-header,
-main, /* 2 */
-menu,
-nav,
-section,
-summary { /* 1 */
-  display: block;
-}
-
-/**
- * Add the correct display in IE 9-.
- */
-
-audio,
-canvas,
-progress,
-video {
-  display: inline-block;
-}
-
-/**
- * Add the correct display in iOS 4-7.
- */
-
-audio:not([controls]) {
-  display: none;
-  height: 0;
-}
-
-/**
- * Add the correct vertical alignment in Chrome, Firefox, and Opera.
- */
-
-progress {
-  vertical-align: baseline;
-}
-
-/**
- * Add the correct display in IE 10-.
- * 1. Add the correct display in IE.
- */
-
-template, /* 1 */
-[hidden] {
-  display: none;
-}
-
-/* Links
-   ========================================================================== */
-
-/**
- * 1. Remove the gray background on active links in IE 10.
- * 2. Remove gaps in links underline in iOS 8+ and Safari 8+.
- */
-
-a {
-  background-color: transparent; /* 1 */
-  -webkit-text-decoration-skip: objects; /* 2 */
-}
-
-/**
- * Remove the outline on focused links when they are also active or hovered
- * in all browsers (opinionated).
- */
-
-a:active,
-a:hover {
-  outline-width: 0;
-}
-
-/* Text-level semantics
-   ========================================================================== */
-
-/**
- * 1. Remove the bottom border in Firefox 39-.
- * 2. Add the correct text decoration in Chrome, Edge, IE, Opera, and Safari.
- */
-
-abbr[title] {
-  border-bottom: none; /* 1 */
-  text-decoration: underline; /* 2 */
-  text-decoration: underline dotted; /* 2 */
-}
-
-/**
- * Prevent the duplicate application of `bolder` by the next rule in Safari 6.
- */
-
-b,
-strong {
-  font-weight: inherit;
-}
-
-/**
- * Add the correct font weight in Chrome, Edge, and Safari.
- */
-
-b,
-strong {
-  font-weight: bolder;
-}
-
-/**
- * Add the correct font style in Android 4.3-.
- */
-
-dfn {
-  font-style: italic;
-}
-
-/**
- * Correct the font size and margin on `h1` elements within `section` and
- * `article` contexts in Chrome, Firefox, and Safari.
- */
-
-h1 {
-  font-size: 2em;
-  margin: 0.67em 0;
-}
-
-/**
- * Add the correct background and color in IE 9-.
- */
-
-mark {
-  background-color: #ff0;
-  color: #000;
-}
-
-/**
- * Add the correct font size in all browsers.
- */
-
-small {
-  font-size: 80%;
-}
-
-/**
- * Prevent `sub` and `sup` elements from affecting the line height in
- * all browsers.
- */
-
-sub,
-sup {
-  font-size: 75%;
-  line-height: 0;
-  position: relative;
-  vertical-align: baseline;
-}
-
-sub {
-  bottom: -0.25em;
-}
-
-sup {
-  top: -0.5em;
-}
-
-/* Embedded content
-   ========================================================================== */
-
-/**
- * Remove the border on images inside links in IE 10-.
- */
-
-img {
-  border-style: none;
-}
-
-/**
- * Hide the overflow in IE.
- */
-
-svg:not(:root) {
-  overflow: hidden;
-}
-
-/* Grouping content
-   ========================================================================== */
-
-/**
- * 1. Correct the inheritance and scaling of font size in all browsers.
- * 2. Correct the odd `em` font sizing in all browsers.
- */
-
-code,
-kbd,
-pre,
-samp {
-  font-family: monospace, monospace; /* 1 */
-  font-size: 1em; /* 2 */
-}
-
-/**
- * Add the correct margin in IE 8.
- */
-
-figure {
-  margin: 1em 40px;
-}
-
-/**
- * 1. Add the correct box sizing in Firefox.
- * 2. Show the overflow in Edge and IE.
- */
-
-hr {
-  box-sizing: content-box; /* 1 */
-  height: 0; /* 1 */
-  overflow: visible; /* 2 */
-}
-
-/* Forms
-   ========================================================================== */
-
-/**
- * 1. Change font properties to `inherit` in all browsers (opinionated).
- * 2. Remove the margin in Firefox and Safari.
- */
-
-button,
-input,
-optgroup,
-select,
-textarea {
-  font: inherit; /* 1 */
-  margin: 0; /* 2 */
-}
-
-/**
- * Restore the font weight unset by the previous rule.
- */
-
-optgroup {
-  font-weight: bold;
-}
-
-/**
- * Show the overflow in IE.
- * 1. Show the overflow in Edge.
- */
-
-button,
-input { /* 1 */
-  overflow: visible;
-}
-
-/**
- * Remove the inheritance of text transform in Edge, Firefox, and IE.
- * 1. Remove the inheritance of text transform in Firefox.
- */
-
-button,
-select { /* 1 */
-  text-transform: none;
-}
-
-/**
- * 1. Prevent a WebKit bug where (2) destroys native `audio` and `video`
- *    controls in Android 4.
- * 2. Correct the inability to style clickable types in iOS and Safari.
- */
-
-button,
-html [type="button"], /* 1 */
-[type="reset"],
-[type="submit"] {
-  -webkit-appearance: button; /* 2 */
-}
-
-/**
- * Remove the inner border and padding in Firefox.
- */
-
-button::-moz-focus-inner,
-[type="button"]::-moz-focus-inner,
-[type="reset"]::-moz-focus-inner,
-[type="submit"]::-moz-focus-inner {
-  border-style: none;
-  padding: 0;
-}
-
-/**
- * Restore the focus styles unset by the previous rule.
- */
-
-button:-moz-focusring,
-[type="button"]:-moz-focusring,
-[type="reset"]:-moz-focusring,
-[type="submit"]:-moz-focusring {
-  outline: 1px dotted ButtonText;
-}
-
-/**
- * Change the border, margin, and padding in all browsers (opinionated).
- */
-
-fieldset {
-  border: 1px solid #c0c0c0;
-  margin: 0 2px;
-  padding: 0.35em 0.625em 0.75em;
-}
-
-/**
- * 1. Correct the text wrapping in Edge and IE.
- * 2. Correct the color inheritance from `fieldset` elements in IE.
- * 3. Remove the padding so developers are not caught out when they zero out
- *    `fieldset` elements in all browsers.
- */
-
-legend {
-  box-sizing: border-box; /* 1 */
-  color: inherit; /* 2 */
-  display: table; /* 1 */
-  max-width: 100%; /* 1 */
-  padding: 0; /* 3 */
-  white-space: normal; /* 1 */
-}
-
-/**
- * Remove the default vertical scrollbar in IE.
- */
-
-textarea {
-  overflow: auto;
-}
-
-/**
- * 1. Add the correct box sizing in IE 10-.
- * 2. Remove the padding in IE 10-.
- */
-
-[type="checkbox"],
-[type="radio"] {
-  box-sizing: border-box; /* 1 */
-  padding: 0; /* 2 */
-}
-
-/**
- * Correct the cursor style of increment and decrement buttons in Chrome.
- */
-
-[type="number"]::-webkit-inner-spin-button,
-[type="number"]::-webkit-outer-spin-button {
-  height: auto;
-}
-
-/**
- * 1. Correct the odd appearance in Chrome and Safari.
- * 2. Correct the outline style in Safari.
- */
-
-[type="search"] {
-  -webkit-appearance: textfield; /* 1 */
-  outline-offset: -2px; /* 2 */
-}
-
-/**
- * Remove the inner padding and cancel buttons in Chrome and Safari on OS X.
- */
-
-[type="search"]::-webkit-search-cancel-button,
-[type="search"]::-webkit-search-decoration {
-  -webkit-appearance: none;
-}
-
-/**
- * Correct the text style of placeholders in Chrome, Edge, and Safari.
- */
-
-::-webkit-input-placeholder {
-  color: inherit;
-  opacity: 0.54;
-}
-
-/**
- * 1. Correct the inability to style clickable types in iOS and Safari.
- * 2. Change font properties to `inherit` in Safari.
- */
-
-::-webkit-file-upload-button {
-  -webkit-appearance: button; /* 1 */
-  font: inherit; /* 2 */
-}
diff --git a/doc/doc-support/styles/vendors/sdr-responsive/debug.less b/doc/doc-support/styles/vendors/sdr-responsive/debug.less
deleted file mode 100644
index 05e50af05753..000000000000
--- a/doc/doc-support/styles/vendors/sdr-responsive/debug.less
+++ /dev/null
@@ -1,23 +0,0 @@
-body {
-	&::after {
-		z-index: 10000;
-		content: "??";
-		position: fixed;
-		top: 0;
-		left: 0;
-		display: block;
-		background: #000;
-		color: #fff;
-		padding: 0 0.2em;
-
-		#screen-xxs-only({ content: "xxs"; });
-		#screen-xs-only({  content:  "xs"; });
-		#screen-sm-only({  content:  "sm"; });
-		#screen-md-only({  content:  "md"; });
-		#screen-lg-only({  content:  "lg"; });
-	}
-}
-
-body > * {
-	outline: 1px solid red;
-}
diff --git a/doc/doc-support/styles/vendors/sdr-responsive/index.less b/doc/doc-support/styles/vendors/sdr-responsive/index.less
deleted file mode 100644
index aace50c85200..000000000000
--- a/doc/doc-support/styles/vendors/sdr-responsive/index.less
+++ /dev/null
@@ -1,3 +0,0 @@
-@import "responsive";
-// This module adds a legend for the responsive sizes.
-//@import "debug";
diff --git a/doc/doc-support/styles/vendors/sdr-responsive/responsive.less b/doc/doc-support/styles/vendors/sdr-responsive/responsive.less
deleted file mode 100644
index 4124808450ce..000000000000
--- a/doc/doc-support/styles/vendors/sdr-responsive/responsive.less
+++ /dev/null
@@ -1,103 +0,0 @@
-// Responsive helpers
-// ------------------
-//
-// *Samuel Dionne-Riel*
-//
-// Usage:
-//
-//   #screen-xs-max({
-//     // Rules here
-//   });
-// 
-// Description
-// ===========
-//
-// Those helpers come in thre kinds.
-// The -max, the -min and -only kinds.
-//
-// -max helpers applies the rules up until the asked width.
-// This means that #screen-sm-max applies to xs and sm
-//
-// -min helpers applies from asked width up until the max.
-// This means that #screen-md-min applies to md and lg.
-//
-// -only helpers applies only to that particular width.
-//
-// Known issue
-// ===========
-//
-// Because of the way less and css works, you have to add the
-// semicolon at the end of the rule, otherwise rules after it
-// at the same level will use the whole rule as a selector.
-//
-// Simplified example:
-//
-// div {
-//   #screen-sm-max({
-//     color:red;
-//   })
-//   span {
-//     background:lime;
-//   }
-// }
-//
-// Will get compiled to:
-// div #screen-sm-max({color:red;}) span {
-//   background: lime;
-// }
-//
-
-// 
-// Bootstrap-compatible defaults.
-//
-
-@screen-xs:                   480px;
-@screen-sm:                   768px;
-@screen-md:                   992px;
-@screen-lg:                   1200px;
-
-// These should be overriden via the cascade.
-@screen-xs-min:               @screen-xs;
-@screen-sm-min:               @screen-sm;
-@screen-md-min:               @screen-md;
-@screen-lg-min:               @screen-lg;
-@screen-xs-max:              (@screen-sm-min - 1);
-@screen-sm-max:              (@screen-md-min - 1);
-@screen-md-max:              (@screen-lg-min - 1);
-@screen-xxs-max:             (@screen-xs-min - 1);
-
-#screen-xxs-max(@rules) { @media screen and (max-width: (@screen-xxs-max)) { @rules(); } }
-#screen-xs-max(@rules)  { @media screen and (max-width: (@screen-xs-max)) { @rules(); } }
-#screen-sm-max(@rules)  { @media screen and (max-width: (@screen-sm-max)) { @rules(); } }
-#screen-md-max(@rules)  { @media screen and (max-width: (@screen-md-max)) { @rules(); } }
-#screen-lg-max(@rules)  { @rules();  }
-
-#screen-xs-min(@rules)  { @media screen and (min-width: @screen-xs-min)                                 { @rules(); } }
-#screen-sm-min(@rules)  { @media screen and (min-width: @screen-sm-min)                                 { @rules(); } }
-#screen-md-min(@rules)  { @media screen and (min-width: @screen-md-min)                                 { @rules(); } }
-#screen-lg-min(@rules)  { @media screen and (min-width: @screen-lg-min)                                 { @rules(); } }
-
-#screen-xxs-only(@rules){ @media screen and (max-width: @screen-xxs-max)                                { @rules(); } }
-#screen-xs-only(@rules) { @media screen and (min-width: @screen-xs-min) and (max-width: @screen-xs-max) { @rules(); } }
-#screen-sm-only(@rules) { @media screen and (min-width: @screen-sm-min) and (max-width: @screen-sm-max) { @rules(); } }
-#screen-md-only(@rules) { @media screen and (min-width: @screen-md-min) and (max-width: @screen-md-max) { @rules(); } }
-#screen-lg-only(@rules) { @media screen and (min-width: @screen-lg-min)                                 { @rules(); } }
-
-
-//
-// Specific values
-//
-
-// Up to and including value.
-#screen-lte(@val, @rules) {
-	@media screen and (max-width: @val) {
-		@rules();
-	}
-}
-
-// Of value and greater.
-#screen-gte(@val, @rules) {
-	@media screen and (min-width: @val) {
-		@rules();
-	}
-}
diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
new file mode 100644
index 000000000000..991d7fefc830
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -0,0 +1,101 @@
+{ pkgs ? (import ../.. {}), nixpkgs ? { }}:
+let
+  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
+  functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
+  version = pkgs.lib.version;
+
+  epub-xsl = pkgs.writeText "epub.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  chunk-xhtml-xsl = pkgs.writeText "chunk-xhtml.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  onepage-xhtml-xsl = pkgs.writeText "onepage-xhtml.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  elasticlunr = pkgs.fetchFromGitHub {
+    owner = "weixsong";
+    repo = "elasticlunr.js";
+    # 2019-07-04
+    rev = "c468634165ecace8281f487a8f0e301a6880473b";
+    sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
+  };
+
+  styles = pkgs.stdenvNoCC.mkDerivation {
+    name = "doc-styles";
+    src = ./styles;
+
+    buildInputs = with pkgs.nodePackages; [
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
+  standard-tools = pkgs.runCommand "standard-doc-support" {}
+  ''
+    mkdir result
+    (
+      cd result
+      ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
+      ln -s ${pkgs.docbook_xsl_ns}/xml/xsl ./xsl
+      ln -s ${epub-xsl} ./epub.xsl
+      ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
+      ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
+
+      ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
+      ln -s ${pkgs.documentation-highlighter} ./highlightjs
+
+      ln -s ${./search.js} ./search.js
+      ln -s ${elasticlunr} ./elasticlunr
+
+      echo -n "${version}" > ./version
+
+      ln -s ${styles} ./style.css
+    )
+    mv result $out
+  '';
+in pkgs.buildEnv {
+  name = "docs-tooling";
+  paths = [ standard-tools locationsXml functionDocs ];
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/parameters.xsl b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
new file mode 100644
index 000000000000..69f9fd9f76e7
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
@@ -0,0 +1,194 @@
+<?xml version='1.0'?>
+<xsl:stylesheet
+ xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+ xmlns:d="http://docbook.org/ns/docbook"
+ version="1.0">
+ <!--
+  `ul` option puts the `ul` underneat the parent's `li`, whereas `dd` and `dt` (default)
+   puts the list of child articles in a peer to the parent. Using ul is easier to target
+   with pure CSS.
+ -->
+ <xsl:param name="toc.list.type" select="'ul'" />
+ <xsl:param name="section.autolabel" select="1" />
+ <xsl:param name="section.label.includes.component.label" select="1" />
+ <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
+ <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js ./index.js'" />
+ <xsl:param name="xref.with.number.and.title" select="1" />
+ <xsl:param name="use.id.as.filename" select="1" />
+ <xsl:param name="chunker.output.encoding" select="'UTF-8'" />
+ <xsl:param name="toc.section.depth" select="99" />
+ <xsl:param name="admon.style" select="''" />
+ <xsl:param name="callout.graphics.extension" select="'.svg'" />
+ <!--
+  Interacts with chunking to make sure each chunk (ie: .html output file)
+  gets a ToC.
+  http://www.sagehill.net/docbookxsl/TOCcontrol.html#SectionTocs
+ -->
+ <xsl:param name="generate.section.toc.level" select="1" />
+
+<!-- <xsl:param name="qanda.in.toc" select="1" />-->
+<xsl:template name="make.toc">
+  <xsl:param name="toc-context" select="."/>
+  <xsl:param name="toc.title.p" select="true()"/>
+  <xsl:param name="nodes" select="/NOT-AN-ELEMENT"/>
+  <xsl:variable name="root-nodes" select="/"/>
+
+  <xsl:variable name="nodes.plus" select="$root-nodes | d:qandaset"/>
+
+  <xsl:variable name="toc.title">
+   <xsl:if test="$toc.title.p">
+    <xsl:choose>
+     <xsl:when test="$make.clean.html != 0">
+      <div class="toc-title">
+       <xsl:call-template name="gentext">
+        <xsl:with-param name="key">TableofContents</xsl:with-param>
+       </xsl:call-template>
+      </div>
+     </xsl:when>
+     <xsl:otherwise>
+      <p>
+       <strong>
+        <xsl:call-template name="gentext">
+         <xsl:with-param name="key">TableofContents</xsl:with-param>
+        </xsl:call-template>
+       </strong>
+      </p>
+     </xsl:otherwise>
+    </xsl:choose>
+   </xsl:if>
+  </xsl:variable>
+
+  <xsl:choose>
+   <xsl:when test="$manual.toc != ''">
+    <xsl:variable name="id">
+     <xsl:call-template name="object.id"/>
+    </xsl:variable>
+    <xsl:variable name="toc" select="document($manual.toc, .)"/>
+    <xsl:variable name="tocentry" select="$toc//d:tocentry[@linkend=$id]"/>
+    <xsl:if test="$tocentry and $tocentry/*">
+     <div class="toc">
+      <xsl:copy-of select="$toc.title"/>
+      <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
+       <xsl:call-template name="toc.list.attributes">
+        <xsl:with-param name="toc-context" select="$toc-context"/>
+        <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
+        <xsl:with-param name="nodes" select="$root-nodes"/>
+       </xsl:call-template>
+       <xsl:call-template name="manual-toc">
+        <xsl:with-param name="tocentry" select="$tocentry/*[1]"/>
+       </xsl:call-template>
+      </xsl:element>
+     </div>
+    </xsl:if>
+   </xsl:when>
+   <xsl:otherwise>
+    <xsl:choose>
+     <xsl:when test="$qanda.in.toc != 0">
+      <xsl:if test="$nodes.plus">
+       <div class="toc">
+        <xsl:copy-of select="$toc.title"/>
+        <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
+         <xsl:call-template name="toc.list.attributes">
+          <xsl:with-param name="toc-context" select="$toc-context"/>
+          <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
+          <xsl:with-param name="nodes" select="$root-nodes"/>
+         </xsl:call-template>
+         <xsl:apply-templates select="$nodes.plus" mode="toc">
+          <xsl:with-param name="toc-context" select="$toc-context"/>
+         </xsl:apply-templates>
+        </xsl:element>
+       </div>
+      </xsl:if>
+     </xsl:when>
+     <xsl:otherwise>
+      <xsl:if test="$root-nodes">
+       <div class="toc">
+        <xsl:copy-of select="$toc.title"/>
+        <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
+         <xsl:call-template name="toc.list.attributes">
+          <xsl:with-param name="toc-context" select="$toc-context"/>
+          <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
+          <xsl:with-param name="nodes" select="$root-nodes"/>
+         </xsl:call-template>
+         <xsl:apply-templates select="$root-nodes" mode="toc">
+          <xsl:with-param name="toc-context" select="$toc-context"/>
+         </xsl:apply-templates>
+        </xsl:element>
+       </div>
+      </xsl:if>
+     </xsl:otherwise>
+    </xsl:choose>
+
+   </xsl:otherwise>
+  </xsl:choose>
+ </xsl:template>
+
+
+
+ <xsl:template name="toc.contexutalization.classes">
+  <xsl:param name="toc-context" />
+  <xsl:param name="initial" select="''" />
+
+  <xsl:attribute name="class">
+   <xsl:value-of select="$initial" />
+   <xsl:if test=". = $toc-context"> current-page</xsl:if>
+   <xsl:if test="./descendant-or-self::node() = $toc-context"> current-section</xsl:if>
+  </xsl:attribute>
+ </xsl:template>
+
+ <xsl:template name="toc.line">
+  <xsl:param name="toc-context" select="."/>
+  <xsl:param name="depth" select="1"/>
+  <xsl:param name="depth.from.context" select="8"/>
+
+  <xsl:call-template name="toc.contexutalization.classes">
+   <xsl:with-param name="toc-context" select="$toc-context" />
+  </xsl:call-template>
+
+  <span>
+
+   <xsl:call-template name="toc.contexutalization.classes">
+    <xsl:with-param name="toc-context" select="$toc-context" />
+    <xsl:with-param name="initial">
+     <xsl:value-of select="local-name(.)"/>
+    </xsl:with-param>
+   </xsl:call-template>
+
+   <!-- * if $autotoc.label.in.hyperlink is zero, then output the label -->
+   <!-- * before the hyperlinked title (as the DSSSL stylesheet does) -->
+   <xsl:if test="$autotoc.label.in.hyperlink = 0">
+    <xsl:variable name="label">
+     <xsl:apply-templates select="." mode="label.markup"/>
+    </xsl:variable>
+    <xsl:copy-of select="$label"/>
+    <xsl:if test="$label != ''">
+     <xsl:value-of select="$autotoc.label.separator"/>
+    </xsl:if>
+   </xsl:if>
+
+   <a>
+    <xsl:attribute name="href">
+     <xsl:call-template name="href.target">
+      <xsl:with-param name="context" select="$toc-context"/>
+      <xsl:with-param name="toc-context" select="$toc-context"/>
+     </xsl:call-template>
+    </xsl:attribute>
+
+    <!-- * if $autotoc.label.in.hyperlink is non-zero, then output the label -->
+    <!-- * as part of the hyperlinked title -->
+    <xsl:if test="not($autotoc.label.in.hyperlink = 0)">
+     <xsl:variable name="label">
+      <xsl:apply-templates select="." mode="label.markup"/>
+     </xsl:variable>
+     <xsl:copy-of select="$label"/>
+     <xsl:if test="$label != ''">
+      <xsl:value-of select="$autotoc.label.separator"/>
+     </xsl:if>
+    </xsl:if>
+
+    <xsl:apply-templates select="." mode="titleabbrev.markup"/>
+   </a>
+  </span>
+ </xsl:template>
+
+</xsl:stylesheet>
diff --git a/pkgs/tools/misc/nix-doc-tools/search.js b/pkgs/tools/misc/nix-doc-tools/search.js
new file mode 100644
index 000000000000..fb21d44dd4dd
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/search.js
@@ -0,0 +1,284 @@
+"use strict";
+
+document.addEventListener("DOMContentLoaded", function(event) {
+    const $body = document.body;
+
+    // Allows applying rules that would break usability without JS
+    $body.classList.add("with-javascript");
+
+    // Adds the expected viewport tag dynamically.
+    // This is because the current docbook output will not add one.
+    const metaTag = document.createElement("meta");
+    metaTag.name = "viewport";
+    metaTag.content = "width=device-width, initial-scale=1";
+    document.querySelector("head").appendChild(metaTag);
+
+    // Adds the search engine
+    new SearchEngine();
+
+    // Enhance the navigation
+    enhanceNavigation();
+
+    makeGlobalTOC();
+});
+
+// Copies the docbook TOC.
+// The original one will be kept with all non-active nodes closed.
+// The one we copy is the global menu.
+const makeGlobalTOC = function () {
+    const $body = document.body;
+
+    const $candidates = [].concat(
+        Array.from($body.querySelectorAll(".section > .toc")),
+        Array.from($body.querySelectorAll(".chapter > .toc")),
+        Array.from($body.querySelectorAll(".book > .toc"))
+    )
+    if ($candidates.length > 0) {
+        const $global_toc = document.createElement("div");
+        $global_toc.id = "global_toc";
+
+        const $toc = $candidates[0].cloneNode(true);
+        $global_toc.appendChild($toc);
+        $body.append($global_toc);
+    }
+    else {
+        console.warn("Couln't find TOC");
+    }
+}
+
+const enhanceNavigation = function() {
+    // Adds a copy of the "up" link to the header
+    let up_td = document.querySelector(".navfooter tr:first-child [align=center]").cloneNode(true);
+    // If "Up" isn't there, use "Home"...
+    if (!up_td.querySelector("a")) {
+        up_td = document.querySelector(".navfooter tr:last-child [align=center]").cloneNode(true);
+    }
+    const next_td = document.querySelector(".navheader tr:last-child td[align=right]");
+    next_td.parentNode.insertBefore(up_td, next_td);
+}
+
+const getDocumentationTitle = () => {
+    const $link = document.querySelector("head > link[rel=home]");
+    if (!$link) {
+        return "";
+    }
+
+    return $link.title;
+};
+
+const SearchEngine = function() {
+    const self = this;
+
+    // http://elasticlunr.com/docs/configuration.js.html
+    const cfg = {
+        //fields: {title: {boost: 2}, body: {boost: 1}}
+    };
+    window.search = this;
+
+    const initDOM = function() {
+        const root = document.createElement("div");
+        root.id = "search-engine";
+        root.classList.add("is-loading");
+        root.style.display = "none";
+        self.root = root;
+
+        // Lazily builds a DOM.
+        root.innerHTML = `
+            <div class="status">(Fetching search index...)</div>
+            <input type="search" />
+            <div class="results"></div>
+        `;
+        document.getElementsByTagName("body")[0].prepend(root);
+
+        // Attaches to input events
+        const input = root.querySelector("input");
+        self.input = input;
+        input.placeholder = "Search the " + getDocumentationTitle() + "...";
+        input.addEventListener("keyup", (event) => search(event.target.value));
+
+        // Adds a search icon to the header
+        const icon = document.createElement("td");
+        icon.classList.add("search-engine");
+        icon.innerHTML = `
+            <button>Search</button>
+        `;
+        document.querySelector(".navheader tr:last-child").prepend(icon);
+        const button = icon.querySelector("button");
+        button.addEventListener("click", (event) => {
+            if (root.style.display === "none") {
+                show();
+            }
+            else {
+                hide();
+            }
+        });
+    };
+
+    const show = function() {
+        document.body.classList.add("with-search");
+        self.root.style.display = "block";
+        self.input.focus();
+    }
+
+    const hide = function() {
+        document.body.classList.remove("with-search");
+        self.root.style.display = "none";
+    }
+
+    const search = function (term) {
+        const $results = self.root.querySelector(".results");
+        const results = self.index.search(term, cfg);
+
+        // Lazily empties search results
+        $results.innerHTML = "";
+        $results.classList.remove("is-empty");
+
+        if (term.trim() === "") {
+            return;
+        }
+
+        const resultsList = document.createElement("ul");
+        resultsList.append(...results.map((result) => {
+            const el = document.createElement("li");
+            const link = document.createElement("a");
+            link.href = result.ref;
+            link.innerText = result.doc.title
+            el.append(link);
+            const para = document.createElement("p");
+            para.innerHTML = makeTeaser(result.doc.body, term.split(" "))
+            el.append(para);
+
+            // Clicks the link from the result row.
+            // This way the clickable target is MUCH larger
+            el.addEventListener("click", (event) => {
+                link.click();
+                // We're following an anchor to the current page? close the search!
+                if (window.location.href.split("#")[0] === link.href.split("#")[0]) {
+                    hide();
+                }
+            });
+
+            return el;
+        }));
+        $results.append(resultsList);
+
+        if (results.length === 0) {
+            $results.classList.add("is-empty");
+            $results.innerText = "Nothing could be found for “" + term + "”";
+        }
+
+    }
+    self.search = search;
+
+    initDOM();
+
+    // Fetches the search index
+
+    self.index = elasticlunr.Index.load(window.searchIndexData);
+    self.root.querySelector(".status").innerText = "Ready!";
+    self.root.classList.remove("is-loading");
+    search(self.input.value);
+}
+
+// lifted from rust-lang-nursery/mdBook 84d4063e4a60f0b0fc2058b9f100f91244d60f99
+// (MPL-2.0)
+function makeTeaser(body, searchterms) {
+    //
+    const results_options = {
+        teaser_word_count: 30,
+    };
+
+        // The strategy is as follows:
+        // First, assign a value to each word in the document:
+        //  Words that correspond to search terms (stemmer aware): 40
+        //  Normal words: 2
+        //  First word in a sentence: 8
+        // Then use a sliding window with a constant number of words and count the
+        // sum of the values of the words within the window. Then use the window that got the
+        // maximum sum. If there are multiple maximas, then get the last one.
+        // Enclose the terms in <em>.
+        var stemmed_searchterms = searchterms.map(function(w) {
+            return elasticlunr.stemmer(w.toLowerCase());
+        });
+        var searchterm_weight = 40;
+        var weighted = []; // contains elements of ["word", weight, index_in_document]
+        // split in sentences, then words
+        var sentences = body.toLowerCase().split('. ');
+        var index = 0;
+        var value = 0;
+        var searchterm_found = false;
+        for (var sentenceindex in sentences) {
+            var words = sentences[sentenceindex].split(' ');
+            value = 8;
+            for (var wordindex in words) {
+                var word = words[wordindex];
+                if (word.length > 0) {
+                    for (var searchtermindex in stemmed_searchterms) {
+                        if (elasticlunr.stemmer(word).startsWith(stemmed_searchterms[searchtermindex])) {
+                            value = searchterm_weight;
+                            searchterm_found = true;
+                        }
+                    };
+                    weighted.push([word, value, index]);
+                    value = 2;
+                }
+                index += word.length;
+                index += 1; // ' ' or '.' if last word in sentence
+            };
+            index += 1; // because we split at a two-char boundary '. '
+        };
+
+        if (weighted.length == 0) {
+            return body;
+        }
+
+        var window_weight = [];
+        var window_size = Math.min(weighted.length, results_options.teaser_word_count);
+
+        var cur_sum = 0;
+        for (var wordindex = 0; wordindex < window_size; wordindex++) {
+            cur_sum += weighted[wordindex][1];
+        };
+        window_weight.push(cur_sum);
+        for (var wordindex = 0; wordindex < weighted.length - window_size; wordindex++) {
+            cur_sum -= weighted[wordindex][1];
+            cur_sum += weighted[wordindex + window_size][1];
+            window_weight.push(cur_sum);
+        };
+
+        if (searchterm_found) {
+            var max_sum = 0;
+            var max_sum_window_index = 0;
+            // backwards
+            for (var i = window_weight.length - 1; i >= 0; i--) {
+                if (window_weight[i] > max_sum) {
+                    max_sum = window_weight[i];
+                    max_sum_window_index = i;
+                }
+            };
+        } else {
+            max_sum_window_index = 0;
+        }
+
+        // add <em/> around searchterms
+        var teaser_split = [];
+        var index = weighted[max_sum_window_index][2];
+        for (var i = max_sum_window_index; i < max_sum_window_index+window_size; i++) {
+            var word = weighted[i];
+            if (index < word[2]) {
+                // missing text from index to start of `word`
+                teaser_split.push(body.substring(index, word[2]));
+                index = word[2];
+            }
+            if (word[1] == searchterm_weight) {
+                teaser_split.push("<em>")
+            }
+            index = word[2] + word[0].length;
+            teaser_split.push(body.substring(word[2], index));
+            if (word[1] == searchterm_weight) {
+                teaser_split.push("</em>")
+            }
+        };
+
+        return teaser_split.join('');
+    }
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/base.less b/pkgs/tools/misc/nix-doc-tools/styles/base.less
new file mode 100644
index 000000000000..95e57d0a0448
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/base.less
@@ -0,0 +1,56 @@
+@import "vendors/sdr-responsive/index";
+@import "vendors/normalize";
+@import "vendors/aardvarklegs/aal";
+
+@gutter: 1em;
+
+* {
+    box-sizing: border-box;
+}
+
+html, body {
+    width: 100%;
+    height: 100%;
+    margin: 0;
+    padding: 0;
+}
+
+body {
+	line-height: 1.7;
+	font-family: Helvetica, Arial, sans-serif;
+	padding: @gutter;
+}
+
+tt, code, kbd, samp, pre, span.command {
+	font-family: monospace;
+
+    // Without this slight adjustment, the monospaced text seems too smushed
+    // with the non-monospaced text.
+    padding-left: 0.4ex;
+    padding-right: 0.4ex;
+
+    // The monospace font often has a character height that's visually bigger 
+    // than the non-monospaced ones. This adjusts for that.
+    font-size: 0.9em;
+}
+
+span.command > strong {
+    font-weight: normal;
+}
+
+// Docbook peppers `<hr />` around. Let's skip them all.
+hr {
+	display: none;
+}
+
+// Less helper to remove the ability to select.
+// This is generally user-hostile, use sparingly.
+#no-select() {
+    -webkit-touch-callout: none;
+    -webkit-user-select: none;
+    -khtml-user-select: none;
+    -moz-user-select: none;
+    -ms-user-select: none;
+    user-select: none;
+    cursor: default;
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/callouts.less b/pkgs/tools/misc/nix-doc-tools/styles/callouts.less
new file mode 100644
index 000000000000..28e788568b20
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/callouts.less
@@ -0,0 +1,80 @@
+
+// Good page to test:
+// → .../sec-pkgs-dockerTools.html
+
+@callout-size: 18px;
+
+// Styles for the callout list.
+.calloutlist {
+	padding-left: @gutter;
+	padding-right: @gutter;
+	table {
+		@_callout-col: 2 * @callout-size;
+		td {
+			border: 0;
+			vertical-align: middle;
+		}
+		// The callout circles.
+		td:first-child {
+			min-height: @_callout-col;
+			width: @_callout-col;
+			max-width: @_callout-col;
+			min-width: @_callout-col;
+			padding: 0;
+			position: relative;
+			& a {
+				text-align: center;
+				position: absolute;
+				display: block;
+				top: 50%;
+				left: 0;
+				right: 0;
+				margin: auto;
+				transform: translateY(-50%);
+			}
+		}
+		td:last-child {
+			& > :last-child {
+				margin-bottom: 0;
+			}
+		}
+	}
+}
+
+.calloutlist table td img,
+.docbook .xref img[src^="images/callouts/"],
+.book .xref img[src^="images/callouts/"],
+.screen img,
+.programlisting img {
+    display: inline-block;
+    width: @callout-size;
+	height: @callout-size;
+	// This removes most of the weirdness from resizing the svg images.
+	border: 1px solid #000;
+	background: #000;
+	border-radius: 100%;
+}
+.docbook .xref img[src^="images/callouts/"],
+.book .xref img[src^="images/callouts/"] {
+	vertical-align: baseline;
+	position: relative;
+	top: 2px;
+}
+
+// Styles to fix the page horizontal scroll issues.
+
+// TODO : figure out a proper fix :/
+.calloutlist {
+	max-width: 100%; // FIXME
+	overflow: auto; // FIXME
+	//table {
+	//	td:last-child {
+	//		overflow: auto;
+	//		//@_padding: 1em;
+	//		//// This... is dirty.
+	//		//// This is because of a `pre` in the `td`. It breaks table width computation magic.
+	//		//max-width: calc(100vw - @_callout-col - @_padding - 2*@gutter);
+	//	}
+	//}
+}
+
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/close.src.svg b/pkgs/tools/misc/nix-doc-tools/styles/close.src.svg
new file mode 100644
index 000000000000..bebc1b78bfb8
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/close.src.svg
@@ -0,0 +1,76 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<!-- Created with Inkscape (http://www.inkscape.org/) -->
+
+<svg
+   xmlns:dc="http://purl.org/dc/elements/1.1/"
+   xmlns:cc="http://creativecommons.org/ns#"
+   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
+   xmlns:svg="http://www.w3.org/2000/svg"
+   xmlns="http://www.w3.org/2000/svg"
+   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
+   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
+   width="100"
+   height="100"
+   viewBox="0 0 26.458333 26.458333"
+   version="1.1"
+   id="svg8"
+   inkscape:version="0.92.4 (5da689c313, 2019-01-14)"
+   sodipodi:docname="close.src.svg">
+  <defs
+     id="defs2" />
+  <sodipodi:namedview
+     id="base"
+     pagecolor="#ffffff"
+     bordercolor="#666666"
+     borderopacity="1.0"
+     inkscape:pageopacity="0.0"
+     inkscape:pageshadow="2"
+     inkscape:zoom="8"
+     inkscape:cx="36.386011"
+     inkscape:cy="37.496944"
+     inkscape:document-units="px"
+     inkscape:current-layer="layer1"
+     showgrid="true"
+     units="px"
+     showguides="true"
+     inkscape:guide-bbox="true"
+     inkscape:pagecheckerboard="true">
+    <inkscape:grid
+       type="xygrid"
+       id="grid838" />
+  </sodipodi:namedview>
+  <metadata
+     id="metadata5">
+    <rdf:RDF>
+      <cc:Work
+         rdf:about="">
+        <dc:format>image/svg+xml</dc:format>
+        <dc:type
+           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
+        <dc:title />
+      </cc:Work>
+    </rdf:RDF>
+  </metadata>
+  <g
+     inkscape:label="Layer 1"
+     inkscape:groupmode="layer"
+     id="layer1"
+     transform="translate(0,-270.54166)">
+    <g
+       id="g837"
+       transform="translate(-2.576409,-3.5000001e-6)">
+      <path
+         sodipodi:nodetypes="ccc"
+         inkscape:connector-curvature="0"
+         id="path815"
+         d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
+         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
+      <path
+         sodipodi:nodetypes="ccc"
+         inkscape:connector-curvature="0"
+         id="path815-6"
+         d="m 21.092471,278.48065 -5.290174,5.29018 5.290174,5.29018"
+         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
+    </g>
+  </g>
+</svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/close.svg b/pkgs/tools/misc/nix-doc-tools/styles/close.svg
new file mode 100644
index 000000000000..536046332353
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/close.svg
@@ -0,0 +1,43 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<svg
+   xmlns:dc="http://purl.org/dc/elements/1.1/"
+   xmlns:cc="http://creativecommons.org/ns#"
+   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
+   xmlns:svg="http://www.w3.org/2000/svg"
+   xmlns="http://www.w3.org/2000/svg"
+   id="svg8"
+   version="1.1"
+   viewBox="0 0 26.458333 26.458333"
+   height="100"
+   width="100">
+  <defs
+     id="defs2" />
+  <metadata
+     id="metadata5">
+    <rdf:RDF>
+      <cc:Work
+         rdf:about="">
+        <dc:format>image/svg+xml</dc:format>
+        <dc:type
+           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
+        <dc:title></dc:title>
+      </cc:Work>
+    </rdf:RDF>
+  </metadata>
+  <g
+     transform="translate(0,-270.54166)"
+     id="layer1">
+    <g
+       transform="translate(-2.576409,-3.5000001e-6)"
+       id="g837">
+      <path
+         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
+         d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
+         id="path815" />
+      <path
+         style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
+         d="m 21.092471,278.48065 -5.290174,5.29018 5.290174,5.29018"
+         id="path815-6" />
+    </g>
+  </g>
+</svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/colors.less b/pkgs/tools/misc/nix-doc-tools/styles/colors.less
new file mode 100644
index 000000000000..22fa95babccf
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/colors.less
@@ -0,0 +1,7 @@
+// NixOS logo colors
+@color-blue-dark: #5277C2;
+@color-blue-light: #7EBAE4;
+
+// Links
+@color-link: #08c;
+@color-link-active: #005580;
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/docbook.less b/pkgs/tools/misc/nix-doc-tools/styles/docbook.less
new file mode 100644
index 000000000000..f8d1c65c2dae
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/docbook.less
@@ -0,0 +1,61 @@
+//
+// Global styles
+//
+
+// Code
+
+pre {
+	max-width: 100%;
+	overflow-y: auto;
+}
+
+code.literal, code.varname {
+	//background-color: #dcdcdc;
+}
+
+.screen,
+.programlisting {
+	//margin-left: -2.5em;
+	//border-radius: .5em;
+	padding-left: 1em;
+	padding-top: .5em;
+	padding-bottom: .5em;
+	padding-right: .5em;
+}
+
+// <nixpkgs-doc/chap-quick-start.html> for a good example
+// The `$` prompts are not selected, neither are they added to the clipboard on
+// copy, allowing easier copy/pasting.
+.prompt {
+	#no-select();
+}
+
+// Chapters
+
+.book > .chapter {
+	@size: 3em;
+	margin-top: @size;
+	margin-bottom: @size;
+	padding-bottom: @size;
+	padding-top: 0;
+	position: relative;
+	border-bottom: 2px solid @color-blue-dark;
+}
+
+.chapter h1.title {
+	margin-bottom: 0;
+}
+
+//.chapter > .titlepage {
+//	background: #fff;
+//	position: sticky;
+//	top: 0;
+//}
+
+// Layout specifics
+
+.navfooter {
+    * {
+        border: 0;
+    }
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less b/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less
new file mode 100644
index 000000000000..68af8dc8e598
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/float-toc.less
@@ -0,0 +1,120 @@
+// Good defaults.
+@toc-side: left;
+@toc-size: 33; // Percent of the width of the screen. NO units.
+@toc-max-width: @toc-size/100 * @screen-lg;
+
+@__toc-vw: @toc-size * 1vw;
+
+// Enables only where it makes sense.
+#screen-sm-min({
+	// Floated TOC with scrollspy
+	#global_toc {
+		@_indent: @gutter/2;
+		@_color: #eee;
+		@_active: darken(@_color, 10%);
+		@_current: @color-blue-light;
+
+		position: fixed;
+		top: @header-height;
+		@{toc-side}: 0;
+		bottom: 0;
+		background: @_color;
+		overflow: auto;
+
+        .toc > p {
+            display: none;
+        }
+
+        span.current-page {
+            font-weight: bold;
+        }
+
+        li:not(.current-section) ul {
+            display: none;
+        }
+
+        ul, li {
+            list-style-type: none;
+            margin: 0;
+            padding: 0;
+        }
+
+		a {
+			display: block;
+		}
+
+        // // Gumshoe-operated single-page doc TOC.
+		// dl > dd {
+		// 	display: none;
+		// 	&.is-open {
+		// 		display: block;
+		// 	}
+		// }
+
+        ul,
+		dl > dt {
+			margin-top: 0;
+			margin-bottom: 0;
+			a {
+				line-height: 2.5;
+			}
+		}
+		dl {
+			margin-left: -@gutter;
+			margin-right: -@gutter;
+		}
+		dl > dd {
+			padding-left: @gutter;
+			padding-right: @gutter;
+		}
+
+        // Links have padding
+        ul > li,
+		dl > dt {
+			a {
+				padding-left: @gutter;
+				padding-right: @gutter;
+			}
+		}
+
+        li.current-section,
+		dl > dd > dl {
+			border-left: @_indent solid @_active;
+		}
+        // This doesn't play well with single-sub-chapter categories.
+        // It looks weirdly broken while it isn't
+        // li .current-page {
+        //     border-left-color: @color-blue-light;
+        // }
+		.active {
+			background: @_active;
+		}
+	}
+
+	body.with-javascript {
+		padding-@{toc-side}: calc(@__toc-vw + @gutter * 1);
+	}
+
+	#global_toc {
+		width: @__toc-vw;
+	}
+
+	body.with-javascript {
+        //.book,
+        .section,
+        .chapter {
+            & > .toc {
+                display: none;
+            }
+        }
+	}
+});
+#screen-lg-min({
+	body.with-javascript {
+		padding-@{toc-side}: calc(@toc-max-width + @gutter * 1);
+		max-width: @screen-lg;
+	}
+	#global_toc {
+		width: @toc-max-width;
+	}
+});
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/header.less b/pkgs/tools/misc/nix-doc-tools/styles/header.less
new file mode 100644
index 000000000000..48569edd9483
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/header.less
@@ -0,0 +1,178 @@
+@header-height: 3rem;
+
+html > body {
+    padding-top: @header-height + @gutter;
+}
+
+// Turns the navigation header into a header bar.
+.navheader {
+    @_action-size: @header-height - @gutter;
+    background: @color-blue-dark;
+    color: #fff;
+    box-shadow: 0px 3px rgba(100,100,100, 0.3);
+    padding: 0;
+    padding-left: 1rem;
+    padding-right: 0.5rem;
+
+    table, tr, td, th {
+        border: 0;
+        padding: 0;
+        margin: 0;
+        width: auto;
+    }
+
+    &, tbody, tr {
+        display: flex;
+    }
+
+    table {
+        flex-grow: 1;
+    }
+
+    tr:first-child th {
+        padding-right: @gutter;
+        max-height: @header-height;
+        overflow: hidden;
+        text-align: left;
+    }
+
+    * {
+        display: inline-block;
+        vertical-align: middle;
+        align-items: center;
+    }
+
+    a, a:active, a:focus, a:visited {
+        color: inherit;
+    }
+
+    tr:first-child {
+        flex-grow: 1;
+    }
+
+    // prev/next links are unwieldy
+    tr:last-child {
+        // Hides &nbsp;
+        td[align] {
+            font-size: 0;
+        }
+        th[align=center] {
+            display: none;
+        }
+        td[align=left] a {
+            #svg-right-arrow();
+            transform: rotate(180deg);
+        }
+        td[align=center] a {
+            #svg-up-arrow();
+        }
+        td[align=right] a {
+            #svg-right-arrow();
+        }
+    }
+
+    td {
+        button {
+            color: inherit;
+            background: transparent;
+            border: 0;
+            padding: 0;
+            margin: 0;
+            font: inherit;
+        }
+        // Icon button type elements
+        a, button {
+            outline: 0;
+            &:active, &:focus {
+                outline: 1px solid rgba(255, 255, 255, 0.5);
+            }
+            text-align: center;
+            display: inline-block;
+            min-width: @_action-size;
+            padding-left: @gutter/2;
+            padding-right: @gutter/2;
+            height: @_action-size;
+            line-height: @_action-size;
+            &::before {
+                display: inline-block;
+                font-size: 1rem;
+                font-weight: bold;
+                padding-left: @gutter/2;
+                padding-right: @gutter/2;
+            }
+            background-repeat: no-repeat;
+            background-size: contain;
+            background-position: center center;
+        }
+    }
+
+
+    h1, h2, table {
+        font-size: inherit;
+        margin: 0;
+        line-height: @header-height;
+    }
+    h2 {
+        font-weight: normal;
+        font-style: italic;
+    }
+
+    height: @header-height;
+
+    z-index: 10;
+    position: fixed;
+    top: 0;
+    left: 0;
+    right: 0;
+
+    // NixOS logo for the header
+    &::before {
+        content: "";
+        display: inline-block;
+        height: @header-height;
+        width: @header-height  * 0.6;
+        min-width: @header-height  * 0.6;
+        #svg-logo();
+        background-repeat: no-repeat;
+        background-size: contain;
+        background-position: center center;
+        margin-right: 1.2ex;
+    }
+
+    // Docbook is "messy" and adds a <hr /> to separate stuff. Hide them.
+    hr { display: none; }
+
+    // Our custom search button
+    .search-engine button {
+        overflow: hidden;
+        text-indent: -999px;
+        #svg-search();
+        .with-search & {
+            #svg-close();
+        }
+    }
+}
+
+// These styles make the anchor links behave as expected considering
+// there is an omnipresent header that breaks scrolling.
+#__fix_links()  {
+    //display: inline-block;
+    //top: -1.4 * @header-height;
+    //position: relative;
+    padding-top: 1.9 * @header-height;
+    margin-top: -1.9 * @header-height;
+    display: inline-block;
+}
+
+.book, .section, .chapter {
+    h1, h2, h3, h4, h5, h6 {
+        a:first-child {
+            #__fix_links();
+        }
+    }
+    .programlisting, .screen {
+        a {
+            #__fix_links();
+        }
+    }
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/hljs/hljs-mono-blue.less b/pkgs/tools/misc/nix-doc-tools/styles/hljs/hljs-mono-blue.less
new file mode 100644
index 000000000000..884c97c7673f
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/hljs/hljs-mono-blue.less
@@ -0,0 +1,59 @@
+/*
+  Five-color theme from a single blue hue.
+*/
+.hljs {
+  display: block;
+  overflow-x: auto;
+  padding: 0.5em;
+  background: #eaeef3;
+}
+
+.hljs {
+  color: #00193a;
+}
+
+.hljs-keyword,
+.hljs-selector-tag,
+.hljs-title,
+.hljs-section,
+.hljs-doctag,
+.hljs-name,
+.hljs-strong {
+  font-weight: bold;
+}
+
+.hljs-comment {
+  color: #738191;
+}
+
+.hljs-string,
+.hljs-title,
+.hljs-section,
+.hljs-built_in,
+.hljs-literal,
+.hljs-type,
+.hljs-addition,
+.hljs-tag,
+.hljs-quote,
+.hljs-name,
+.hljs-selector-id,
+.hljs-selector-class {
+  color: #0048ab;
+}
+
+.hljs-meta,
+.hljs-subst,
+.hljs-symbol,
+.hljs-regexp,
+.hljs-attribute,
+.hljs-deletion,
+.hljs-variable,
+.hljs-template-variable,
+.hljs-link,
+.hljs-bullet {
+  color: #4c81c9;
+}
+
+.hljs-emphasis {
+  font-style: italic;
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/hljs/index.less b/pkgs/tools/misc/nix-doc-tools/styles/hljs/index.less
new file mode 100644
index 000000000000..a4f3f2ac7478
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/hljs/index.less
@@ -0,0 +1 @@
+@import "hljs-mono-blue";
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/hljs/test.less b/pkgs/tools/misc/nix-doc-tools/styles/hljs/test.less
new file mode 100644
index 000000000000..6a27e3682a86
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/hljs/test.less
@@ -0,0 +1,48 @@
+.screen,
+.programlisting {
+	color: #ffffff;
+	background-color: #282c34;
+}
+
+.hljs-keyword,
+.hljs-selector-tag,
+.hljs-title,
+.hljs-section,
+.hljs-doctag,
+.hljs-name,
+.hljs-attr,
+.hljs-strong {
+	color: #c5a5c5;
+}
+
+.hljs-string,
+.hljs-title,
+.hljs-section,
+.hljs-built_in,
+.hljs-literal,
+.hljs-type,
+.hljs-addition,
+.hljs-tag,
+.hljs-quote,
+.hljs-name,
+.hljs-selector-id,
+.hljs-selector-class {
+	color: #9bc977;
+}
+
+.hljs-meta,
+.hljs-subst,
+.hljs-symbol,
+.hljs-regexp,
+.hljs-attribute,
+.hljs-deletion,
+.hljs-variable,
+.hljs-template-variable,
+.hljs-link,
+.hljs-bullet {
+	color: #4c81c9;
+}
+
+.hljs-emphasis {
+	font-style: italic;
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/index.less b/pkgs/tools/misc/nix-doc-tools/styles/index.less
new file mode 100644
index 000000000000..074acbed7934
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/index.less
@@ -0,0 +1,21 @@
+// The index contains only imports and overriden configuration variables.
+
+// Base and resets
+@import "base";
+
+// SVG icons
+@import "svg";
+
+// Theme specifics
+@import "hljs/index";
+@import "theme";
+
+// Basic layouting
+@import "callouts";
+@import "docbook";
+@import "search";
+@import "toc";
+@import "header";
+
+// Float TOC module
+@import "float-toc";
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/logo.svg b/pkgs/tools/misc/nix-doc-tools/styles/logo.svg
new file mode 100644
index 000000000000..c026b4e65f6e
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/logo.svg
@@ -0,0 +1 @@
+<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 45.388 39.375"><defs><linearGradient id="c"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".232" stop-color="#fff"/><stop offset="1" stop-color="#fff"/></linearGradient><linearGradient id="b"><stop offset="0" stop-color="#699ad7"/><stop offset=".243" stop-color="#7eb1dd"/><stop offset="1" stop-color="#7ebae4"/></linearGradient><linearGradient id="a"><stop offset="0" stop-color="#415e9a"/><stop offset=".232" stop-color="#4a6baf"/><stop offset="1" stop-color="#5277c3"/></linearGradient><linearGradient y2="880.377" x2="-414.387" y1="782.336" x1="-584.199" gradientTransform="translate(864.696 -1491.34)" gradientUnits="userSpaceOnUse" id="e" xlink:href="#c"/><linearGradient y2="460.518" x2="389.576" y1="351.411" x1="200.597" gradientTransform="translate(210.82 -765.276)" gradientUnits="userSpaceOnUse" id="d" xlink:href="#c"/></defs><g transform="matrix(.09049 0 0 .09049 -14.16 84.455)" stroke-width="11.051"><g transform="rotate(-60 226.358 -449.372)"><path d="M449.719-420.513l122.197 211.675-56.157.527-32.624-56.87-32.857 56.566-27.902-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="f" fill="url(#d)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/></g><path style="isolation:auto;mix-blend-mode:normal" d="M309.549-710.388l122.197 211.675-56.157.527-32.624-56.87-32.856 56.566-27.903-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="g" color="#000" overflow="visible" fill="url(#e)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/><use height="100%" width="100%" transform="rotate(60 728.236 -692.24)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(180 477.504 -570.819)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(120 407.34 -716.084)" xlink:href="#g"/><use height="100%" width="100%" transform="rotate(-120 407.288 -715.87)" xlink:href="#g"/></g></svg>
\ No newline at end of file
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/nixos.svg b/pkgs/tools/misc/nix-doc-tools/styles/nixos.svg
new file mode 100644
index 000000000000..61ec25f3a0b7
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/nixos.svg
@@ -0,0 +1 @@
+<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 45.388 39.375"><defs><linearGradient id="c"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".232" stop-color="#fff"/><stop offset="1" stop-color="#fff"/></linearGradient><linearGradient id="b"><stop offset="0" stop-color="#699ad7"/><stop offset=".243" stop-color="#7eb1dd"/><stop offset="1" stop-color="#7ebae4"/></linearGradient><linearGradient id="a"><stop offset="0" stop-color="#415e9a"/><stop offset=".232" stop-color="#4a6baf"/><stop offset="1" stop-color="#5277c3"/></linearGradient><linearGradient y2="880.377" x2="-414.387" y1="782.336" x1="-584.199" gradientTransform="translate(864.696 -1491.34)" gradientUnits="userSpaceOnUse" id="e" xlink:href="#c"/><linearGradient y2="460.518" x2="389.576" y1="351.411" x1="200.597" gradientTransform="translate(210.82 -765.276)" gradientUnits="userSpaceOnUse" id="d" xlink:href="#c"/></defs><g transform="matrix(.09049 0 0 .09049 -14.16 84.455)" stroke-width="11.051"><g transform="rotate(-60 226.358 -449.372)"><path d="M449.719-420.513l122.197 211.675-56.157.527-32.624-56.87-32.857 56.566-27.902-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="f" fill="url(#d)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/></g><path style="isolation:auto;mix-blend-mode:normal" d="M309.549-710.388l122.197 211.675-56.157.527-32.624-56.87-32.856 56.566-27.903-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="g" color="#000" overflow="visible" fill="url(#e)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/><use height="100%" width="100%" transform="rotate(60 728.236 -692.24)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(180 477.504 -570.819)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(120 407.34 -716.084)" xlink:href="#g"/><use height="100%" width="100%" transform="rotate(-120 407.288 -715.87)" xlink:href="#g"/></g></svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/right-arrow.src.svg b/pkgs/tools/misc/nix-doc-tools/styles/right-arrow.src.svg
new file mode 100644
index 000000000000..6ab396329098
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/right-arrow.src.svg
@@ -0,0 +1,66 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<!-- Created with Inkscape (http://www.inkscape.org/) -->
+
+<svg
+   xmlns:dc="http://purl.org/dc/elements/1.1/"
+   xmlns:cc="http://creativecommons.org/ns#"
+   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
+   xmlns:svg="http://www.w3.org/2000/svg"
+   xmlns="http://www.w3.org/2000/svg"
+   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
+   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
+   width="100"
+   height="100"
+   viewBox="0 0 26.458333 26.458333"
+   version="1.1"
+   id="svg8"
+   inkscape:version="0.92.4 (5da689c313, 2019-01-14)"
+   sodipodi:docname="right-arrow.src.svg">
+  <defs
+     id="defs2" />
+  <sodipodi:namedview
+     id="base"
+     pagecolor="#ffffff"
+     bordercolor="#666666"
+     borderopacity="1.0"
+     inkscape:pageopacity="0.0"
+     inkscape:pageshadow="2"
+     inkscape:zoom="8"
+     inkscape:cx="58.448511"
+     inkscape:cy="37.496944"
+     inkscape:document-units="px"
+     inkscape:current-layer="layer1"
+     showgrid="true"
+     units="px"
+     showguides="true"
+     inkscape:guide-bbox="true"
+     inkscape:pagecheckerboard="true">
+    <inkscape:grid
+       type="xygrid"
+       id="grid838" />
+  </sodipodi:namedview>
+  <metadata
+     id="metadata5">
+    <rdf:RDF>
+      <cc:Work
+         rdf:about="">
+        <dc:format>image/svg+xml</dc:format>
+        <dc:type
+           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
+        <dc:title></dc:title>
+      </cc:Work>
+    </rdf:RDF>
+  </metadata>
+  <g
+     inkscape:label="Layer 1"
+     inkscape:groupmode="layer"
+     id="layer1"
+     transform="translate(0,-270.54166)">
+    <path
+       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
+       d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
+       id="path815"
+       inkscape:connector-curvature="0"
+       sodipodi:nodetypes="ccc" />
+  </g>
+</svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/right-arrow.svg b/pkgs/tools/misc/nix-doc-tools/styles/right-arrow.svg
new file mode 100644
index 000000000000..d79eb2836617
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/right-arrow.svg
@@ -0,0 +1,35 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<svg
+   xmlns:dc="http://purl.org/dc/elements/1.1/"
+   xmlns:cc="http://creativecommons.org/ns#"
+   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
+   xmlns:svg="http://www.w3.org/2000/svg"
+   xmlns="http://www.w3.org/2000/svg"
+   id="svg8"
+   version="1.1"
+   viewBox="0 0 26.458333 26.458333"
+   height="100"
+   width="100">
+  <defs
+     id="defs2" />
+  <metadata
+     id="metadata5">
+    <rdf:RDF>
+      <cc:Work
+         rdf:about="">
+        <dc:format>image/svg+xml</dc:format>
+        <dc:type
+           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
+        <dc:title></dc:title>
+      </cc:Work>
+    </rdf:RDF>
+  </metadata>
+  <g
+     transform="translate(0,-270.54166)"
+     id="layer1">
+    <path
+       id="path815"
+       d="m 10.51868,278.48065 5.290174,5.29018 -5.290174,5.29018"
+       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
+  </g>
+</svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/search.less b/pkgs/tools/misc/nix-doc-tools/styles/search.less
new file mode 100644
index 000000000000..96cbab56a6d3
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/search.less
@@ -0,0 +1,96 @@
+// ugh... I don't like removing the body's scrollbar as this also scrolls the
+// user up. Though this fixes the sure-to-be-annoying "double scrollbars" issue.
+body.with-search {
+    overflow-y: hidden;
+}
+
+#search-engine {
+    background: #fff;
+    padding: @gutter;
+    position: fixed;
+    top: @header-height;
+    left: 0;
+    right: 0;
+    bottom: 0;
+    overflow-y: auto;
+
+    // The global TOC is later in the DOM.
+    // This ensures the search is on top of the TOC.
+    z-index: 10;
+
+    // Text shown when there are no results.
+    .is-empty {
+        text-align: center;
+        font-style: italic;
+    }
+
+    // Results list
+    .results {
+        ul {
+            margin: 0;
+            margin-left: -@gutter;
+            margin-right: -@gutter;
+        }
+
+        li {
+            position: relative;
+            list-style-type: none;
+            margin: 0;
+            padding: 0;
+            padding-top:    @gutter;
+            padding-bottom: @gutter;
+            padding-left: @gutter;
+            padding-right: @gutter;
+            &:not(:last-child) {
+                &::after {
+                    content: "";
+                    display: block;
+                    border-top: 1px solid rgba(0, 0, 0, 0.6);
+                    position: absolute;
+                    bottom: 0;
+                    left: @gutter;
+                    right: @gutter;
+                }
+            }
+
+            &:hover {
+                cursor: pointer;
+                background-color: lighten(#7EBAE4, 22%);
+            }
+
+            a {
+                font-weight: bold;
+                display: block;
+            }
+
+            // We know there's only one <p>, so it's safe to make
+            // this a larger selector.
+            p {
+                margin-bottom: 0;
+            }
+        }
+        em {
+            @_overlap: 0.3rem;
+            font-style: italic;
+            background-color: lighten(#7EBAE4, 17%);
+            padding-left:  @_overlap;
+            padding-right: @_overlap;
+            margin-left:  -@_overlap;
+            margin-right: -@_overlap;
+        }
+    }
+
+    input {
+        display: block;
+        width: 100%;
+        padding-left:@gutter/2;
+        padding-right:@gutter/2;
+    }
+
+    &:not(.is-loading) .status {
+        display: none;
+    }
+    &.is-loading > * {
+        opacity: 0.5
+    }
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/search.svg b/pkgs/tools/misc/nix-doc-tools/styles/search.svg
new file mode 100644
index 000000000000..9dc81deef28a
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/search.svg
@@ -0,0 +1 @@
+<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 100 100" fill="#ffffff"><g><g><g><g><path d="M69.902,72.704L58.967,61.769c-2.997,1.961-6.579,3.111-10.444,3.111c-10.539,0-19.062-8.542-19.062-19.081 c0-10.519,8.522-19.061,19.062-19.061c10.521,0,19.06,8.542,19.06,19.061c0,3.679-1.036,7.107-2.828,10.011l11.013,11.011 c0.583,0.567,0.094,1.981-1.076,3.148l-1.64,1.644C71.882,72.78,70.468,73.269,69.902,72.704z M61.249,45.799 c0-7.033-5.695-12.727-12.727-12.727c-7.033,0-12.745,5.694-12.745,12.727c0,7.033,5.712,12.745,12.745,12.745 C55.554,58.544,61.249,52.833,61.249,45.799z"></path></g></g></g></g></svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/svg.less b/pkgs/tools/misc/nix-doc-tools/styles/svg.less
new file mode 100644
index 000000000000..07c389b43312
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/svg.less
@@ -0,0 +1,34 @@
+// Quick notes about adding images:
+// This uses an external pipeline in default.nix to replace the @SVG_* tokens
+// with files from this directory with their name uppercased.
+
+#svg(@svg) {
+    // ugh, that's an ugly hack... but escape() apparently doesn't deal well with percent signs.
+    @_data: replace(escape(@svg), "%", "PERCENT");
+    background-image: replace(~"url('data:image/svg+xml;utf8,@{_data}')", "PERCENT", "%");
+}
+
+#svg-logo() {
+    // The NixOS logo, in white.
+    #svg(@SVG_LOGO);
+}
+
+#svg-search() {
+    // https://thenounproject.com/search/?q=15028&i=15028
+    // Public domain (CC0)
+    #svg(@SVG_SEARCH);
+}
+
+#svg-close() {
+    // Made by samueldr. Made available under the documentation and the repository license.
+    #svg(@SVG_CLOSE);
+}
+
+#svg-right-arrow() {
+    // Made by samueldr. Made available under the documentation and the repository license.
+    #svg(@SVG_RIGHT_ARROW);
+}
+#svg-up-arrow() {
+    // Made by samueldr. Made available under the documentation and the repository license.
+    #svg(@SVG_UP_ARROW);
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/theme.less b/pkgs/tools/misc/nix-doc-tools/styles/theme.less
new file mode 100644
index 000000000000..f2e513c75f51
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/theme.less
@@ -0,0 +1,15 @@
+@import "colors";
+
+@aal-font-size: 17px;
+
+a {
+	color: @color-link;
+	text-decoration: none;
+	&:hover, &:active {
+		outline: 0;
+	}
+	&:focus, &:hover {
+		color: @color-link-active;
+		text-decoration: underline;
+	}
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/toc.less b/pkgs/tools/misc/nix-doc-tools/styles/toc.less
new file mode 100644
index 000000000000..92653ad55f52
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/toc.less
@@ -0,0 +1,24 @@
+// Hides part of the TOC not in scope for multi-page output.
+// This will be useful only when the global toc JS will not work.
+
+.section,
+.chapter {
+    // Hides sections not in scope
+    & > .toc ul.toc {
+        & li:not(.current-section) > ul,
+        & > li > ul > li:not(.current-section) {
+            display: none;
+        }
+    }
+
+    // Shows current page as bold
+    span.current-page {
+        font-weight: bold;
+    }
+}
+
+// Hides uselessly duplicated sub-toc.
+// Ideally it would not be in the output.
+body.with-javascript .chapter > .toc {
+    display: none;
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/up-arrow.src.svg b/pkgs/tools/misc/nix-doc-tools/styles/up-arrow.src.svg
new file mode 100644
index 000000000000..274430b6bb99
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/up-arrow.src.svg
@@ -0,0 +1,73 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<!-- Created with Inkscape (http://www.inkscape.org/) -->
+
+<svg
+   xmlns:dc="http://purl.org/dc/elements/1.1/"
+   xmlns:cc="http://creativecommons.org/ns#"
+   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
+   xmlns:svg="http://www.w3.org/2000/svg"
+   xmlns="http://www.w3.org/2000/svg"
+   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
+   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
+   width="100"
+   height="100"
+   viewBox="0 0 26.458333 26.458333"
+   version="1.1"
+   id="svg8"
+   inkscape:version="0.92.4 (5da689c313, 2019-01-14)"
+   sodipodi:docname="up-arrow.src.svg">
+  <defs
+     id="defs2" />
+  <sodipodi:namedview
+     id="base"
+     pagecolor="#ffffff"
+     bordercolor="#666666"
+     borderopacity="1.0"
+     inkscape:pageopacity="0.0"
+     inkscape:pageshadow="2"
+     inkscape:zoom="8"
+     inkscape:cx="36.386011"
+     inkscape:cy="37.496944"
+     inkscape:document-units="px"
+     inkscape:current-layer="layer1"
+     showgrid="true"
+     units="px"
+     showguides="true"
+     inkscape:guide-bbox="true"
+     inkscape:pagecheckerboard="true">
+    <inkscape:grid
+       type="xygrid"
+       id="grid838" />
+    <sodipodi:guide
+       position="0,13.229166"
+       orientation="0,1"
+       id="guide926"
+       inkscape:locked="false"
+       inkscape:label=""
+       inkscape:color="rgb(0,0,255)" />
+  </sodipodi:namedview>
+  <metadata
+     id="metadata5">
+    <rdf:RDF>
+      <cc:Work
+         rdf:about="">
+        <dc:format>image/svg+xml</dc:format>
+        <dc:type
+           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
+        <dc:title></dc:title>
+      </cc:Work>
+    </rdf:RDF>
+  </metadata>
+  <g
+     inkscape:label="Layer 1"
+     inkscape:groupmode="layer"
+     id="layer1"
+     transform="translate(0,-270.54166)">
+    <path
+       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1"
+       d="m 7.9389865,283.77083 5.2901805,-5.29017 5.29018,5.29017"
+       id="path815-3"
+       inkscape:connector-curvature="0"
+       sodipodi:nodetypes="ccc" />
+  </g>
+</svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/up-arrow.svg b/pkgs/tools/misc/nix-doc-tools/styles/up-arrow.svg
new file mode 100644
index 000000000000..c7897853d540
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/up-arrow.svg
@@ -0,0 +1,35 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<svg
+   xmlns:dc="http://purl.org/dc/elements/1.1/"
+   xmlns:cc="http://creativecommons.org/ns#"
+   xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
+   xmlns:svg="http://www.w3.org/2000/svg"
+   xmlns="http://www.w3.org/2000/svg"
+   id="svg8"
+   version="1.1"
+   viewBox="0 0 26.458333 26.458333"
+   height="100"
+   width="100">
+  <defs
+     id="defs2" />
+  <metadata
+     id="metadata5">
+    <rdf:RDF>
+      <cc:Work
+         rdf:about="">
+        <dc:format>image/svg+xml</dc:format>
+        <dc:type
+           rdf:resource="http://purl.org/dc/dcmitype/StillImage" />
+        <dc:title></dc:title>
+      </cc:Work>
+    </rdf:RDF>
+  </metadata>
+  <g
+     transform="translate(0,-270.54166)"
+     id="layer1">
+    <path
+       id="path815-3"
+       d="m 7.9389865,283.77083 5.2901805,-5.29017 5.29018,5.29017"
+       style="fill:none;stroke:#ffffff;stroke-width:1.58749998;stroke-linecap:round;stroke-linejoin:round;stroke-miterlimit:4;stroke-dasharray:none;stroke-opacity:1" />
+  </g>
+</svg>
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/vendors/aardvarklegs/aal.less b/pkgs/tools/misc/nix-doc-tools/styles/vendors/aardvarklegs/aal.less
new file mode 100644
index 000000000000..d58959402d4d
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/vendors/aardvarklegs/aal.less
@@ -0,0 +1,103 @@
+// aardvark.legs by Anatoli Papirovski - http://fecklessmind.com/
+// Licensed under the MIT license. http://www.opensource.org/licenses/mit-license.php
+// URL: http://aardvark.fecklessmind.com/aal.css.txt
+
+@aal-font-size: 14px;
+
+// Reset first. Modified version of Eric Meyer and Paul Chaplin reset 
+// from http://meyerweb.com/eric/tools/css/reset/ 
+html, body, div, span, applet, object, iframe,
+h1, h2, h3, h4, h5, h6, p, blockquote, pre,
+a, abbr, acronym, address, big, cite, code,
+del, dfn, em, font, img, ins, kbd, q, s, samp,
+small, strike, strong, sub, sup, tt, var,
+b, u, i, center,
+dl, dt, dd, ol, ul, li,
+fieldset, form, label, legend,
+table, caption, tbody, tfoot, thead, tr, th, td,
+header, nav, section, article, aside, footer
+{border: 0; margin: 0; outline: 0; padding: 0; background: transparent; vertical-align: baseline;}
+
+blockquote, q {quotes: none;}
+blockquote:before,blockquote:after,q:before,q:after {content: ''; content: none;}
+
+header, nav, section, article, aside, footer {display: block;}
+
+// Basic styles
+body {background: #fff; color: #000; font: .75em/1.5em Helvetica, Arial, "Liberation Sans", "Bitstream Vera Sans", sans-serif;}
+
+html, html>body {font-size: @aal-font-size;}
+
+img {display: inline-block; vertical-align: bottom;}
+
+h1,h2,h3,h4,h5,h6,strong,b,dt,th {font-weight: 700;}
+address,cite,em,i,caption,dfn,var {font-style: italic;}
+
+h1 {margin: 0 0 0.75em; font-size: 2em;}
+h2 {margin: 0 0 1em; font-size: 1.5em;}
+h3 {margin: 0 0 1.286em; font-size: 1.167em;}
+h4 {margin: 0 0 1.5em; font-size: 1em;}
+h5 {margin: 0 0 1.8em; font-size: .834em;}
+h6 {margin: 0 0 2em; font-size: .75em;}
+
+p,ul,ol,dl,blockquote,pre {margin: 0 0 1.5em;}
+
+li ul,li ol {margin: 0;}
+ul {list-style: outside disc;}
+ol {list-style: outside decimal;}
+li {margin: 0 0 0 2em;}
+dd {padding-left: 1.5em;}
+blockquote {padding: 0 1.5em;}
+
+a {text-decoration: underline;}
+a:hover {text-decoration: none;}
+abbr,acronym {border-bottom: 1px dotted; cursor: help;}
+del {text-decoration: line-through;}
+ins {text-decoration: overline;}
+sub {font-size: .834em; line-height: 1em; vertical-align: sub;}
+sup {font-size: .834em; line-height: 1em; vertical-align: super;}
+
+tt,code,kbd,samp,pre {font-size: 1em; font-family: "Courier New", Courier, monospace;}
+
+// Table styles
+table {border-collapse: collapse; border-spacing: 0; margin: 0 0 1.5em;}
+caption {text-align: left;}
+th, td {padding: .25em .5em;}
+tbody td, tbody th {border: 1px solid #000;}
+tfoot {font-style: italic;}
+
+// Form styles
+// FIXME : em sizes instead of px.
+// FIXME : less mixins.
+fieldset {clear: both;}
+legend {padding: 0 0 1.286em; font-size: 1.167em; font-weight: 700;}
+fieldset fieldset legend {padding: 0 0 1.5em; font-size: 1em;}
+* html legend {margin-left: -7px;}
+*+html legend {margin-left: -7px;}
+
+form .field, form .buttons {clear: both; margin: 0 0 1.5em;}
+form .field label {display: block;}
+form ul.fields li {list-style-type: none; margin: 0;}
+form ul.inline li, form ul.inline label {display: inline;}
+form ul.inline li {padding: 0 .75em 0 0;}
+
+input.radio, input.checkbox {vertical-align: top;}
+label, button, input.submit, input.image {cursor: pointer;}
+* html input.radio, * html input.checkbox {vertical-align: middle;}
+*+html input.radio, *+html input.checkbox {vertical-align: middle;}
+
+textarea {overflow: auto;}
+input.text, input.password, textarea, select {margin: 0; font: 1em/1.3 Helvetica, Arial, "Liberation Sans", "Bitstream Vera Sans", sans-serif; vertical-align: baseline;}
+input.text, input.password, textarea         {border: 1px solid #444; border-bottom-color: #666; border-right-color: #666; padding: 2px;}
+
+* html button {margin: 0 .34em 0 0;}
+*+html button {margin: 0 .34em 0 0;}
+
+form.horizontal .field       {padding-left: 150px;}
+form.horizontal .field label {display: inline; float: left; width: 140px; margin-left: -150px;}
+
+// Useful classes
+// FIXME : less mixins.
+// FIXME : Good responsive defaults.
+img.left  {display: inline; float: left; margin: 0 1.5em .75em 0;}
+img.right {display: inline; float: right; margin: 0 0 .75em .75em;}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/vendors/normalize.less b/pkgs/tools/misc/nix-doc-tools/styles/vendors/normalize.less
new file mode 100644
index 000000000000..e70ffc56222c
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/vendors/normalize.less
@@ -0,0 +1,420 @@
+/*! normalize.css v4.1.1 | MIT License | github.com/necolas/normalize.css */
+
+/**
+ * 1. Change the default font family in all browsers (opinionated).
+ * 2. Prevent adjustments of font size after orientation changes in IE and iOS.
+ */
+
+html {
+  font-family: sans-serif; /* 1 */
+  -ms-text-size-adjust: 100%; /* 2 */
+  -webkit-text-size-adjust: 100%; /* 2 */
+}
+
+/**
+ * Remove the margin in all browsers (opinionated).
+ */
+
+body {
+  margin: 0;
+}
+
+/* HTML5 display definitions
+   ========================================================================== */
+
+/**
+ * Add the correct display in IE 9-.
+ * 1. Add the correct display in Edge, IE, and Firefox.
+ * 2. Add the correct display in IE.
+ */
+
+article,
+aside,
+details, /* 1 */
+figcaption,
+figure,
+footer,
+header,
+main, /* 2 */
+menu,
+nav,
+section,
+summary { /* 1 */
+  display: block;
+}
+
+/**
+ * Add the correct display in IE 9-.
+ */
+
+audio,
+canvas,
+progress,
+video {
+  display: inline-block;
+}
+
+/**
+ * Add the correct display in iOS 4-7.
+ */
+
+audio:not([controls]) {
+  display: none;
+  height: 0;
+}
+
+/**
+ * Add the correct vertical alignment in Chrome, Firefox, and Opera.
+ */
+
+progress {
+  vertical-align: baseline;
+}
+
+/**
+ * Add the correct display in IE 10-.
+ * 1. Add the correct display in IE.
+ */
+
+template, /* 1 */
+[hidden] {
+  display: none;
+}
+
+/* Links
+   ========================================================================== */
+
+/**
+ * 1. Remove the gray background on active links in IE 10.
+ * 2. Remove gaps in links underline in iOS 8+ and Safari 8+.
+ */
+
+a {
+  background-color: transparent; /* 1 */
+  -webkit-text-decoration-skip: objects; /* 2 */
+}
+
+/**
+ * Remove the outline on focused links when they are also active or hovered
+ * in all browsers (opinionated).
+ */
+
+a:active,
+a:hover {
+  outline-width: 0;
+}
+
+/* Text-level semantics
+   ========================================================================== */
+
+/**
+ * 1. Remove the bottom border in Firefox 39-.
+ * 2. Add the correct text decoration in Chrome, Edge, IE, Opera, and Safari.
+ */
+
+abbr[title] {
+  border-bottom: none; /* 1 */
+  text-decoration: underline; /* 2 */
+  text-decoration: underline dotted; /* 2 */
+}
+
+/**
+ * Prevent the duplicate application of `bolder` by the next rule in Safari 6.
+ */
+
+b,
+strong {
+  font-weight: inherit;
+}
+
+/**
+ * Add the correct font weight in Chrome, Edge, and Safari.
+ */
+
+b,
+strong {
+  font-weight: bolder;
+}
+
+/**
+ * Add the correct font style in Android 4.3-.
+ */
+
+dfn {
+  font-style: italic;
+}
+
+/**
+ * Correct the font size and margin on `h1` elements within `section` and
+ * `article` contexts in Chrome, Firefox, and Safari.
+ */
+
+h1 {
+  font-size: 2em;
+  margin: 0.67em 0;
+}
+
+/**
+ * Add the correct background and color in IE 9-.
+ */
+
+mark {
+  background-color: #ff0;
+  color: #000;
+}
+
+/**
+ * Add the correct font size in all browsers.
+ */
+
+small {
+  font-size: 80%;
+}
+
+/**
+ * Prevent `sub` and `sup` elements from affecting the line height in
+ * all browsers.
+ */
+
+sub,
+sup {
+  font-size: 75%;
+  line-height: 0;
+  position: relative;
+  vertical-align: baseline;
+}
+
+sub {
+  bottom: -0.25em;
+}
+
+sup {
+  top: -0.5em;
+}
+
+/* Embedded content
+   ========================================================================== */
+
+/**
+ * Remove the border on images inside links in IE 10-.
+ */
+
+img {
+  border-style: none;
+}
+
+/**
+ * Hide the overflow in IE.
+ */
+
+svg:not(:root) {
+  overflow: hidden;
+}
+
+/* Grouping content
+   ========================================================================== */
+
+/**
+ * 1. Correct the inheritance and scaling of font size in all browsers.
+ * 2. Correct the odd `em` font sizing in all browsers.
+ */
+
+code,
+kbd,
+pre,
+samp {
+  font-family: monospace, monospace; /* 1 */
+  font-size: 1em; /* 2 */
+}
+
+/**
+ * Add the correct margin in IE 8.
+ */
+
+figure {
+  margin: 1em 40px;
+}
+
+/**
+ * 1. Add the correct box sizing in Firefox.
+ * 2. Show the overflow in Edge and IE.
+ */
+
+hr {
+  box-sizing: content-box; /* 1 */
+  height: 0; /* 1 */
+  overflow: visible; /* 2 */
+}
+
+/* Forms
+   ========================================================================== */
+
+/**
+ * 1. Change font properties to `inherit` in all browsers (opinionated).
+ * 2. Remove the margin in Firefox and Safari.
+ */
+
+button,
+input,
+optgroup,
+select,
+textarea {
+  font: inherit; /* 1 */
+  margin: 0; /* 2 */
+}
+
+/**
+ * Restore the font weight unset by the previous rule.
+ */
+
+optgroup {
+  font-weight: bold;
+}
+
+/**
+ * Show the overflow in IE.
+ * 1. Show the overflow in Edge.
+ */
+
+button,
+input { /* 1 */
+  overflow: visible;
+}
+
+/**
+ * Remove the inheritance of text transform in Edge, Firefox, and IE.
+ * 1. Remove the inheritance of text transform in Firefox.
+ */
+
+button,
+select { /* 1 */
+  text-transform: none;
+}
+
+/**
+ * 1. Prevent a WebKit bug where (2) destroys native `audio` and `video`
+ *    controls in Android 4.
+ * 2. Correct the inability to style clickable types in iOS and Safari.
+ */
+
+button,
+html [type="button"], /* 1 */
+[type="reset"],
+[type="submit"] {
+  -webkit-appearance: button; /* 2 */
+}
+
+/**
+ * Remove the inner border and padding in Firefox.
+ */
+
+button::-moz-focus-inner,
+[type="button"]::-moz-focus-inner,
+[type="reset"]::-moz-focus-inner,
+[type="submit"]::-moz-focus-inner {
+  border-style: none;
+  padding: 0;
+}
+
+/**
+ * Restore the focus styles unset by the previous rule.
+ */
+
+button:-moz-focusring,
+[type="button"]:-moz-focusring,
+[type="reset"]:-moz-focusring,
+[type="submit"]:-moz-focusring {
+  outline: 1px dotted ButtonText;
+}
+
+/**
+ * Change the border, margin, and padding in all browsers (opinionated).
+ */
+
+fieldset {
+  border: 1px solid #c0c0c0;
+  margin: 0 2px;
+  padding: 0.35em 0.625em 0.75em;
+}
+
+/**
+ * 1. Correct the text wrapping in Edge and IE.
+ * 2. Correct the color inheritance from `fieldset` elements in IE.
+ * 3. Remove the padding so developers are not caught out when they zero out
+ *    `fieldset` elements in all browsers.
+ */
+
+legend {
+  box-sizing: border-box; /* 1 */
+  color: inherit; /* 2 */
+  display: table; /* 1 */
+  max-width: 100%; /* 1 */
+  padding: 0; /* 3 */
+  white-space: normal; /* 1 */
+}
+
+/**
+ * Remove the default vertical scrollbar in IE.
+ */
+
+textarea {
+  overflow: auto;
+}
+
+/**
+ * 1. Add the correct box sizing in IE 10-.
+ * 2. Remove the padding in IE 10-.
+ */
+
+[type="checkbox"],
+[type="radio"] {
+  box-sizing: border-box; /* 1 */
+  padding: 0; /* 2 */
+}
+
+/**
+ * Correct the cursor style of increment and decrement buttons in Chrome.
+ */
+
+[type="number"]::-webkit-inner-spin-button,
+[type="number"]::-webkit-outer-spin-button {
+  height: auto;
+}
+
+/**
+ * 1. Correct the odd appearance in Chrome and Safari.
+ * 2. Correct the outline style in Safari.
+ */
+
+[type="search"] {
+  -webkit-appearance: textfield; /* 1 */
+  outline-offset: -2px; /* 2 */
+}
+
+/**
+ * Remove the inner padding and cancel buttons in Chrome and Safari on OS X.
+ */
+
+[type="search"]::-webkit-search-cancel-button,
+[type="search"]::-webkit-search-decoration {
+  -webkit-appearance: none;
+}
+
+/**
+ * Correct the text style of placeholders in Chrome, Edge, and Safari.
+ */
+
+::-webkit-input-placeholder {
+  color: inherit;
+  opacity: 0.54;
+}
+
+/**
+ * 1. Correct the inability to style clickable types in iOS and Safari.
+ * 2. Change font properties to `inherit` in Safari.
+ */
+
+::-webkit-file-upload-button {
+  -webkit-appearance: button; /* 1 */
+  font: inherit; /* 2 */
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/debug.less b/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/debug.less
new file mode 100644
index 000000000000..05e50af05753
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/debug.less
@@ -0,0 +1,23 @@
+body {
+	&::after {
+		z-index: 10000;
+		content: "??";
+		position: fixed;
+		top: 0;
+		left: 0;
+		display: block;
+		background: #000;
+		color: #fff;
+		padding: 0 0.2em;
+
+		#screen-xxs-only({ content: "xxs"; });
+		#screen-xs-only({  content:  "xs"; });
+		#screen-sm-only({  content:  "sm"; });
+		#screen-md-only({  content:  "md"; });
+		#screen-lg-only({  content:  "lg"; });
+	}
+}
+
+body > * {
+	outline: 1px solid red;
+}
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/index.less b/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/index.less
new file mode 100644
index 000000000000..aace50c85200
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/index.less
@@ -0,0 +1,3 @@
+@import "responsive";
+// This module adds a legend for the responsive sizes.
+//@import "debug";
diff --git a/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/responsive.less b/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/responsive.less
new file mode 100644
index 000000000000..4124808450ce
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/styles/vendors/sdr-responsive/responsive.less
@@ -0,0 +1,103 @@
+// Responsive helpers
+// ------------------
+//
+// *Samuel Dionne-Riel*
+//
+// Usage:
+//
+//   #screen-xs-max({
+//     // Rules here
+//   });
+// 
+// Description
+// ===========
+//
+// Those helpers come in thre kinds.
+// The -max, the -min and -only kinds.
+//
+// -max helpers applies the rules up until the asked width.
+// This means that #screen-sm-max applies to xs and sm
+//
+// -min helpers applies from asked width up until the max.
+// This means that #screen-md-min applies to md and lg.
+//
+// -only helpers applies only to that particular width.
+//
+// Known issue
+// ===========
+//
+// Because of the way less and css works, you have to add the
+// semicolon at the end of the rule, otherwise rules after it
+// at the same level will use the whole rule as a selector.
+//
+// Simplified example:
+//
+// div {
+//   #screen-sm-max({
+//     color:red;
+//   })
+//   span {
+//     background:lime;
+//   }
+// }
+//
+// Will get compiled to:
+// div #screen-sm-max({color:red;}) span {
+//   background: lime;
+// }
+//
+
+// 
+// Bootstrap-compatible defaults.
+//
+
+@screen-xs:                   480px;
+@screen-sm:                   768px;
+@screen-md:                   992px;
+@screen-lg:                   1200px;
+
+// These should be overriden via the cascade.
+@screen-xs-min:               @screen-xs;
+@screen-sm-min:               @screen-sm;
+@screen-md-min:               @screen-md;
+@screen-lg-min:               @screen-lg;
+@screen-xs-max:              (@screen-sm-min - 1);
+@screen-sm-max:              (@screen-md-min - 1);
+@screen-md-max:              (@screen-lg-min - 1);
+@screen-xxs-max:             (@screen-xs-min - 1);
+
+#screen-xxs-max(@rules) { @media screen and (max-width: (@screen-xxs-max)) { @rules(); } }
+#screen-xs-max(@rules)  { @media screen and (max-width: (@screen-xs-max)) { @rules(); } }
+#screen-sm-max(@rules)  { @media screen and (max-width: (@screen-sm-max)) { @rules(); } }
+#screen-md-max(@rules)  { @media screen and (max-width: (@screen-md-max)) { @rules(); } }
+#screen-lg-max(@rules)  { @rules();  }
+
+#screen-xs-min(@rules)  { @media screen and (min-width: @screen-xs-min)                                 { @rules(); } }
+#screen-sm-min(@rules)  { @media screen and (min-width: @screen-sm-min)                                 { @rules(); } }
+#screen-md-min(@rules)  { @media screen and (min-width: @screen-md-min)                                 { @rules(); } }
+#screen-lg-min(@rules)  { @media screen and (min-width: @screen-lg-min)                                 { @rules(); } }
+
+#screen-xxs-only(@rules){ @media screen and (max-width: @screen-xxs-max)                                { @rules(); } }
+#screen-xs-only(@rules) { @media screen and (min-width: @screen-xs-min) and (max-width: @screen-xs-max) { @rules(); } }
+#screen-sm-only(@rules) { @media screen and (min-width: @screen-sm-min) and (max-width: @screen-sm-max) { @rules(); } }
+#screen-md-only(@rules) { @media screen and (min-width: @screen-md-min) and (max-width: @screen-md-max) { @rules(); } }
+#screen-lg-only(@rules) { @media screen and (min-width: @screen-lg-min)                                 { @rules(); } }
+
+
+//
+// Specific values
+//
+
+// Up to and including value.
+#screen-lte(@val, @rules) {
+	@media screen and (max-width: @val) {
+		@rules();
+	}
+}
+
+// Of value and greater.
+#screen-gte(@val, @rules) {
+	@media screen and (min-width: @val) {
+		@rules();
+	}
+}
