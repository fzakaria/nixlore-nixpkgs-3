From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/81] docs: Completely restyle docs
Date: Tue, 03 Sep 2019 17:42:19 +0000
Message-ID: <68020.patch.6a9c768728f7@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/6a9c768728f79fd6e624f6da876c42b6298ffee0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/default.nix                   |  15 +
 doc/doc-support/styles/bakefile.less          | 291 ------------
 doc/doc-support/styles/base.less              |  56 +++
 doc/doc-support/styles/callouts.less          |  80 ++++
 doc/doc-support/styles/close.src.svg          |  76 ++++
 doc/doc-support/styles/close.svg              |  43 ++
 doc/doc-support/styles/colors.less            |   7 +
 doc/doc-support/styles/docbook.less           |  61 +++
 doc/doc-support/styles/float-toc.less         | 120 +++++
 doc/doc-support/styles/header.less            | 175 ++++++++
 .../styles/hljs/hljs-mono-blue.less           |  59 +++
 doc/doc-support/styles/hljs/index.less        |   1 +
 doc/doc-support/styles/hljs/test.less         |  48 ++
 doc/doc-support/styles/index.less             |  21 +-
 doc/doc-support/styles/logo.svg               |   1 +
 doc/doc-support/styles/nixos.svg              |   1 +
 doc/doc-support/styles/right-arrow.src.svg    |  66 +++
 doc/doc-support/styles/right-arrow.svg        |  35 ++
 doc/doc-support/styles/search.less            |  73 ++-
 doc/doc-support/styles/search.svg             |   1 +
 doc/doc-support/styles/svg.less               |  30 ++
 doc/doc-support/styles/theme.less             |  15 +
 doc/doc-support/styles/toc.less               |  24 +
 .../styles/vendors/aardvarklegs/aal.less      | 103 +++++
 doc/doc-support/styles/vendors/normalize.less | 420 ++++++++++++++++++
 .../styles/vendors/sdr-responsive/debug.less  |  23 +
 .../styles/vendors/sdr-responsive/index.less  |   3 +
 .../vendors/sdr-responsive/responsive.less    | 103 +++++
 28 files changed, 1657 insertions(+), 294 deletions(-)
 delete mode 100644 doc/doc-support/styles/bakefile.less
 create mode 100644 doc/doc-support/styles/base.less
 create mode 100644 doc/doc-support/styles/callouts.less
 create mode 100644 doc/doc-support/styles/close.src.svg
 create mode 100644 doc/doc-support/styles/close.svg
 create mode 100644 doc/doc-support/styles/colors.less
 create mode 100644 doc/doc-support/styles/docbook.less
 create mode 100644 doc/doc-support/styles/float-toc.less
 create mode 100644 doc/doc-support/styles/header.less
 create mode 100644 doc/doc-support/styles/hljs/hljs-mono-blue.less
 create mode 100644 doc/doc-support/styles/hljs/index.less
 create mode 100644 doc/doc-support/styles/hljs/test.less
 create mode 100644 doc/doc-support/styles/logo.svg
 create mode 100644 doc/doc-support/styles/nixos.svg
 create mode 100644 doc/doc-support/styles/right-arrow.src.svg
 create mode 100644 doc/doc-support/styles/right-arrow.svg
 create mode 100644 doc/doc-support/styles/search.svg
 create mode 100644 doc/doc-support/styles/svg.less
 create mode 100644 doc/doc-support/styles/theme.less
 create mode 100644 doc/doc-support/styles/toc.less
 create mode 100644 doc/doc-support/styles/vendors/aardvarklegs/aal.less
 create mode 100644 doc/doc-support/styles/vendors/normalize.less
 create mode 100644 doc/doc-support/styles/vendors/sdr-responsive/debug.less
 create mode 100644 doc/doc-support/styles/vendors/sdr-responsive/index.less
 create mode 100644 doc/doc-support/styles/vendors/sdr-responsive/responsive.less

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 99e5c651de41..967da2c664e9 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -48,9 +48,24 @@ let
 
     buildInputs = with pkgs.nodePackages; [
       less
+      svgo
     ];
 
     buildPhase = ''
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
       lessc index.less $out
     '';
 
diff --git a/doc/doc-support/styles/bakefile.less b/doc/doc-support/styles/bakefile.less
deleted file mode 100644
index 474dd32e3fb1..000000000000
--- a/doc/doc-support/styles/bakefile.less
+++ /dev/null
@@ -1,291 +0,0 @@
-/* Copied from http://bakefile.sourceforge.net/, which appears
-   licensed under the GNU GPL. */
-
-
-/***************************************************************************
-                             Basic headers and text:
- ***************************************************************************/
-
-body
-{
-    font-family: "Nimbus Sans L", sans-serif;
-    font-size: 1em;
-    background: white;
-    margin: 2em 1em 2em 1em;
-}
-
-h1, h2, h3, h4
-{
-    color: #005aa0;
-}
-
-h1 /* title */
-{
-    font-size: 200%;
-}
-
-h2 /* chapters, appendices, subtitle */
-{
-    font-size: 180%;
-}
-
-div.book
-{
-    text-align: center;
-}
-
-div.book > div
-{
-    /*
-     * based on https://medium.com/@zkareemz/golden-ratio-62b3b6d4282a
-     * we do 70 characters per line to fit code listings better
-     * 70 * (font-size / 1.618)
-     * expression for emacs:
-     * (* 70 (/ 1 1.618))
-     */
-    max-width: 43.2em;
-    text-align: left;
-    margin: auto;
-}
-
-/* Extra space between chapters, appendices. */
-div.chapter > div.titlepage h2, div.appendix > div.titlepage h2
-{
-    margin-top: 1.5em;
-}
-
-div.section > div.titlepage h2 /* sections */
-{
-    font-size: 150%;
-    margin-top: 1.5em;
-}
-
-h3 /* subsections */
-{
-    font-size: 125%;
-}
-
-div.simplesect h2
-{
-    font-size: 110%;
-}
-
-div.appendix h3
-{
-    font-size: 150%;
-    margin-top: 1.5em;
-}
-
-div.refnamediv h2, div.refsynopsisdiv h2, div.refsection h2 /* refentry parts */
-{
-    margin-top: 1.4em;
-    font-size: 125%;
-}
-
-div.refsection h3
-{
-    font-size: 110%;
-}
-
-
-/***************************************************************************
-                               Examples:
- ***************************************************************************/
-
-div.example
-{
-    border: 1px solid #b0b0b0;
-    padding: 6px 6px;
-    margin-left: 1.5em;
-    margin-right: 1.5em;
-    background: #f4f4f8;
-    border-radius: 0.4em;
-    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
-}
-
-div.example p.title
-{
-    margin-top: 0em;
-}
-
-div.example pre
-{
-    box-shadow: none;
-}
-
-
-/***************************************************************************
-                            Screen dumps:
- ***************************************************************************/
-
-pre.screen, pre.programlisting
-{
-    border: 1px solid #b0b0b0;
-    padding: 3px 3px;
-    margin-left: 0.5em;
-    margin-right: 0.5em;
-
-    background: #f4f4f8;
-    font-family: monospace;
-    border-radius: 0.4em;
-    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
-}
-
-div.example pre.programlisting
-{
-    border: 0px;
-    padding: 0 0;
-    margin: 0 0 0 0;
-}
-
-/***************************************************************************
-                               Notes, warnings etc:
- ***************************************************************************/
-
-.note, .warning
-{
-    border: 1px solid #b0b0b0;
-    padding: 3px 3px;
-    margin-left: 1.5em;
-    margin-right: 1.5em;
-    margin-bottom: 1em;
-    padding: 0.3em 0.3em 0.3em 0.3em;
-    background: #fffff5;
-    border-radius: 0.4em;
-    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
-}
-
-div.note, div.warning
-{
-    font-style: italic;
-}
-
-div.note h3, div.warning h3
-{
-    color: red;
-    font-size: 100%;
-    padding-right: 0.5em;
-    display: inline;
-}
-
-div.note p, div.warning p
-{
-    margin-bottom: 0em;
-}
-
-div.note h3 + p, div.warning h3 + p
-{
-    display: inline;
-}
-
-div.note h3
-{
-    color: blue;
-    font-size: 100%;
-}
-
-div.navfooter *
-{
-    font-size: 90%;
-}
-
-
-/***************************************************************************
-                        Links colors and highlighting:
- ***************************************************************************/
-
-a { text-decoration: none; }
-a:hover { text-decoration: underline; }
-a:link { color: #0048b3; }
-a:visited { color: #002a6a; }
-
-
-/***************************************************************************
-                              Table of contents:
- ***************************************************************************/
-
-div.toc
-{
-    font-size: 90%;
-}
-
-div.toc dl
-{
-    margin-top: 0em;
-    margin-bottom: 0em;
-}
-
-
-/***************************************************************************
-                               Special elements:
- ***************************************************************************/
-
-tt, code
-{
-    color: #400000;
-}
-
-.term
-{
-    font-weight: bold;
-
-}
-
-div.variablelist dd p, div.glosslist dd p
-{
-    margin-top: 0em;
-}
-
-div.variablelist dd, div.glosslist dd
-{
-    margin-left: 1.5em;
-}
-
-div.glosslist dt
-{
-    font-style: italic;
-}
-
-.varname
-{
-    color: #400000;
-}
-
-span.command strong
-{
-    font-weight: normal;
-    color: #400000;
-}
-
-div.calloutlist table
-{
-    box-shadow: none;
-}
-
-table
-{
-    border-collapse: collapse;
-    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
-}
-
-table.simplelist
-{
-    text-align: left;
-    color: #005aa0;
-    border: 0;
-    padding: 5px;
-    background: #fffff5;
-    font-weight: normal;
-    font-style: italic;
-    box-shadow: none;
-    margin-bottom: 1em;
-}
-
-div.navheader table, div.navfooter table {
-    box-shadow: none;
-}
-
-div.affiliation
-{
-    font-style: italic;
-}
diff --git a/doc/doc-support/styles/base.less b/doc/doc-support/styles/base.less
new file mode 100644
index 000000000000..95e57d0a0448
--- /dev/null
+++ b/doc/doc-support/styles/base.less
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
diff --git a/doc/doc-support/styles/callouts.less b/doc/doc-support/styles/callouts.less
new file mode 100644
index 000000000000..28e788568b20
--- /dev/null
+++ b/doc/doc-support/styles/callouts.less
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
diff --git a/doc/doc-support/styles/close.src.svg b/doc/doc-support/styles/close.src.svg
new file mode 100644
index 000000000000..bebc1b78bfb8
--- /dev/null
+++ b/doc/doc-support/styles/close.src.svg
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
diff --git a/doc/doc-support/styles/close.svg b/doc/doc-support/styles/close.svg
new file mode 100644
index 000000000000..536046332353
--- /dev/null
+++ b/doc/doc-support/styles/close.svg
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
diff --git a/doc/doc-support/styles/colors.less b/doc/doc-support/styles/colors.less
new file mode 100644
index 000000000000..22fa95babccf
--- /dev/null
+++ b/doc/doc-support/styles/colors.less
@@ -0,0 +1,7 @@
+// NixOS logo colors
+@color-blue-dark: #5277C2;
+@color-blue-light: #7EBAE4;
+
+// Links
+@color-link: #08c;
+@color-link-active: #005580;
diff --git a/doc/doc-support/styles/docbook.less b/doc/doc-support/styles/docbook.less
new file mode 100644
index 000000000000..f8d1c65c2dae
--- /dev/null
+++ b/doc/doc-support/styles/docbook.less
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
diff --git a/doc/doc-support/styles/float-toc.less b/doc/doc-support/styles/float-toc.less
new file mode 100644
index 000000000000..68af8dc8e598
--- /dev/null
+++ b/doc/doc-support/styles/float-toc.less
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
diff --git a/doc/doc-support/styles/header.less b/doc/doc-support/styles/header.less
new file mode 100644
index 000000000000..4b13394cc5fc
--- /dev/null
+++ b/doc/doc-support/styles/header.less
@@ -0,0 +1,175 @@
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
+    padding-right: 1rem;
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
+        *[align=center] {
+            display: none;
+        }
+        td[align=left] a {
+            #svg-right-arrow();
+            transform: rotate(180deg);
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
diff --git a/doc/doc-support/styles/hljs/hljs-mono-blue.less b/doc/doc-support/styles/hljs/hljs-mono-blue.less
new file mode 100644
index 000000000000..884c97c7673f
--- /dev/null
+++ b/doc/doc-support/styles/hljs/hljs-mono-blue.less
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
diff --git a/doc/doc-support/styles/hljs/index.less b/doc/doc-support/styles/hljs/index.less
new file mode 100644
index 000000000000..a4f3f2ac7478
--- /dev/null
+++ b/doc/doc-support/styles/hljs/index.less
@@ -0,0 +1 @@
+@import "hljs-mono-blue";
diff --git a/doc/doc-support/styles/hljs/test.less b/doc/doc-support/styles/hljs/test.less
new file mode 100644
index 000000000000..6a27e3682a86
--- /dev/null
+++ b/doc/doc-support/styles/hljs/test.less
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
diff --git a/doc/doc-support/styles/index.less b/doc/doc-support/styles/index.less
index d0f4688f979e..074acbed7934 100644
--- a/doc/doc-support/styles/index.less
+++ b/doc/doc-support/styles/index.less
@@ -1,2 +1,21 @@
-@import "bakefile";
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
 @import "search";
+@import "toc";
+@import "header";
+
+// Float TOC module
+@import "float-toc";
diff --git a/doc/doc-support/styles/logo.svg b/doc/doc-support/styles/logo.svg
new file mode 100644
index 000000000000..c026b4e65f6e
--- /dev/null
+++ b/doc/doc-support/styles/logo.svg
@@ -0,0 +1 @@
+<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 45.388 39.375"><defs><linearGradient id="c"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".232" stop-color="#fff"/><stop offset="1" stop-color="#fff"/></linearGradient><linearGradient id="b"><stop offset="0" stop-color="#699ad7"/><stop offset=".243" stop-color="#7eb1dd"/><stop offset="1" stop-color="#7ebae4"/></linearGradient><linearGradient id="a"><stop offset="0" stop-color="#415e9a"/><stop offset=".232" stop-color="#4a6baf"/><stop offset="1" stop-color="#5277c3"/></linearGradient><linearGradient y2="880.377" x2="-414.387" y1="782.336" x1="-584.199" gradientTransform="translate(864.696 -1491.34)" gradientUnits="userSpaceOnUse" id="e" xlink:href="#c"/><linearGradient y2="460.518" x2="389.576" y1="351.411" x1="200.597" gradientTransform="translate(210.82 -765.276)" gradientUnits="userSpaceOnUse" id="d" xlink:href="#c"/></defs><g transform="matrix(.09049 0 0 .09049 -14.16 84.455)" stroke-width="11.051"><g transform="rotate(-60 226.358 -449.372)"><path d="M449.719-420.513l122.197 211.675-56.157.527-32.624-56.87-32.857 56.566-27.902-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="f" fill="url(#d)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/></g><path style="isolation:auto;mix-blend-mode:normal" d="M309.549-710.388l122.197 211.675-56.157.527-32.624-56.87-32.856 56.566-27.903-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="g" color="#000" overflow="visible" fill="url(#e)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/><use height="100%" width="100%" transform="rotate(60 728.236 -692.24)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(180 477.504 -570.819)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(120 407.34 -716.084)" xlink:href="#g"/><use height="100%" width="100%" transform="rotate(-120 407.288 -715.87)" xlink:href="#g"/></g></svg>
\ No newline at end of file
diff --git a/doc/doc-support/styles/nixos.svg b/doc/doc-support/styles/nixos.svg
new file mode 100644
index 000000000000..61ec25f3a0b7
--- /dev/null
+++ b/doc/doc-support/styles/nixos.svg
@@ -0,0 +1 @@
+<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 45.388 39.375"><defs><linearGradient id="c"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".232" stop-color="#fff"/><stop offset="1" stop-color="#fff"/></linearGradient><linearGradient id="b"><stop offset="0" stop-color="#699ad7"/><stop offset=".243" stop-color="#7eb1dd"/><stop offset="1" stop-color="#7ebae4"/></linearGradient><linearGradient id="a"><stop offset="0" stop-color="#415e9a"/><stop offset=".232" stop-color="#4a6baf"/><stop offset="1" stop-color="#5277c3"/></linearGradient><linearGradient y2="880.377" x2="-414.387" y1="782.336" x1="-584.199" gradientTransform="translate(864.696 -1491.34)" gradientUnits="userSpaceOnUse" id="e" xlink:href="#c"/><linearGradient y2="460.518" x2="389.576" y1="351.411" x1="200.597" gradientTransform="translate(210.82 -765.276)" gradientUnits="userSpaceOnUse" id="d" xlink:href="#c"/></defs><g transform="matrix(.09049 0 0 .09049 -14.16 84.455)" stroke-width="11.051"><g transform="rotate(-60 226.358 -449.372)"><path d="M449.719-420.513l122.197 211.675-56.157.527-32.624-56.87-32.857 56.566-27.902-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="f" fill="url(#d)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/></g><path style="isolation:auto;mix-blend-mode:normal" d="M309.549-710.388l122.197 211.675-56.157.527-32.624-56.87-32.856 56.566-27.903-.011-14.29-24.69 46.81-80.49-33.23-57.826z" id="g" color="#000" overflow="visible" fill="url(#e)" fill-rule="evenodd" stroke-width="33.154" stroke-linejoin="round"/><use height="100%" width="100%" transform="rotate(60 728.236 -692.24)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(180 477.504 -570.819)" xlink:href="#f"/><use height="100%" width="100%" transform="rotate(120 407.34 -716.084)" xlink:href="#g"/><use height="100%" width="100%" transform="rotate(-120 407.288 -715.87)" xlink:href="#g"/></g></svg>
diff --git a/doc/doc-support/styles/right-arrow.src.svg b/doc/doc-support/styles/right-arrow.src.svg
new file mode 100644
index 000000000000..6ab396329098
--- /dev/null
+++ b/doc/doc-support/styles/right-arrow.src.svg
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
diff --git a/doc/doc-support/styles/right-arrow.svg b/doc/doc-support/styles/right-arrow.svg
new file mode 100644
index 000000000000..d79eb2836617
--- /dev/null
+++ b/doc/doc-support/styles/right-arrow.svg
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
diff --git a/doc/doc-support/styles/search.less b/doc/doc-support/styles/search.less
index 526123c2a2d3..f90272fd98d6 100644
--- a/doc/doc-support/styles/search.less
+++ b/doc/doc-support/styles/search.less
@@ -1,3 +1,72 @@
-#searchresult em {
-    font-weight: bold;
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
+        }
+
+        & > li {
+            list-style-type: none;
+            margin: 0;
+            padding: 0;
+            padding-top: @gutter;
+            &:not(:first-child) {
+                border-top: 1px solid rgba(0, 0, 0, 0.6);
+                margin-top: @gutter;
+            }
+
+            a {
+                font-weight: bold;
+                display: block;
+            }
+        }
+        em {
+            @_overlap: 0.3rem;
+            font-style: italic;
+            background-color: lighten(#7EBAE4, 20%);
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
 }
diff --git a/doc/doc-support/styles/search.svg b/doc/doc-support/styles/search.svg
new file mode 100644
index 000000000000..9dc81deef28a
--- /dev/null
+++ b/doc/doc-support/styles/search.svg
@@ -0,0 +1 @@
+<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 100 100" fill="#ffffff"><g><g><g><g><path d="M69.902,72.704L58.967,61.769c-2.997,1.961-6.579,3.111-10.444,3.111c-10.539,0-19.062-8.542-19.062-19.081 c0-10.519,8.522-19.061,19.062-19.061c10.521,0,19.06,8.542,19.06,19.061c0,3.679-1.036,7.107-2.828,10.011l11.013,11.011 c0.583,0.567,0.094,1.981-1.076,3.148l-1.64,1.644C71.882,72.78,70.468,73.269,69.902,72.704z M61.249,45.799 c0-7.033-5.695-12.727-12.727-12.727c-7.033,0-12.745,5.694-12.745,12.727c0,7.033,5.712,12.745,12.745,12.745 C55.554,58.544,61.249,52.833,61.249,45.799z"></path></g></g></g></g></svg>
diff --git a/doc/doc-support/styles/svg.less b/doc/doc-support/styles/svg.less
new file mode 100644
index 000000000000..3d7d83f84304
--- /dev/null
+++ b/doc/doc-support/styles/svg.less
@@ -0,0 +1,30 @@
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
diff --git a/doc/doc-support/styles/theme.less b/doc/doc-support/styles/theme.less
new file mode 100644
index 000000000000..f2e513c75f51
--- /dev/null
+++ b/doc/doc-support/styles/theme.less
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
diff --git a/doc/doc-support/styles/toc.less b/doc/doc-support/styles/toc.less
new file mode 100644
index 000000000000..92653ad55f52
--- /dev/null
+++ b/doc/doc-support/styles/toc.less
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
diff --git a/doc/doc-support/styles/vendors/aardvarklegs/aal.less b/doc/doc-support/styles/vendors/aardvarklegs/aal.less
new file mode 100644
index 000000000000..d58959402d4d
--- /dev/null
+++ b/doc/doc-support/styles/vendors/aardvarklegs/aal.less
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
diff --git a/doc/doc-support/styles/vendors/normalize.less b/doc/doc-support/styles/vendors/normalize.less
new file mode 100644
index 000000000000..e70ffc56222c
--- /dev/null
+++ b/doc/doc-support/styles/vendors/normalize.less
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
diff --git a/doc/doc-support/styles/vendors/sdr-responsive/debug.less b/doc/doc-support/styles/vendors/sdr-responsive/debug.less
new file mode 100644
index 000000000000..05e50af05753
--- /dev/null
+++ b/doc/doc-support/styles/vendors/sdr-responsive/debug.less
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
diff --git a/doc/doc-support/styles/vendors/sdr-responsive/index.less b/doc/doc-support/styles/vendors/sdr-responsive/index.less
new file mode 100644
index 000000000000..aace50c85200
--- /dev/null
+++ b/doc/doc-support/styles/vendors/sdr-responsive/index.less
@@ -0,0 +1,3 @@
+@import "responsive";
+// This module adds a legend for the responsive sizes.
+//@import "debug";
diff --git a/doc/doc-support/styles/vendors/sdr-responsive/responsive.less b/doc/doc-support/styles/vendors/sdr-responsive/responsive.less
new file mode 100644
index 000000000000..4124808450ce
--- /dev/null
+++ b/doc/doc-support/styles/vendors/sdr-responsive/responsive.less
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
