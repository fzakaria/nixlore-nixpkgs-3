From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/81] docs: Enhance navigation
Date: Tue, 03 Sep 2019 17:42:21 +0000
Message-ID: <68020.patch.38f0292c97cf@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/38f0292c97cf9eddd974bae2f831d166e8eff5e7
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/search.js               | 14 +++++
 doc/doc-support/styles/header.less      |  7 ++-
 doc/doc-support/styles/search.less      | 36 ++++++++++--
 doc/doc-support/styles/svg.less         |  4 ++
 doc/doc-support/styles/up-arrow.src.svg | 73 +++++++++++++++++++++++++
 doc/doc-support/styles/up-arrow.svg     | 35 ++++++++++++
 6 files changed, 161 insertions(+), 8 deletions(-)
 create mode 100644 doc/doc-support/styles/up-arrow.src.svg
 create mode 100644 doc/doc-support/styles/up-arrow.svg

diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
index 3285e68c80cc..2d54c45b907f 100644
--- a/doc/doc-support/search.js
+++ b/doc/doc-support/search.js
@@ -3,8 +3,22 @@
 document.addEventListener("DOMContentLoaded", function(event) {
     // Adds the search engine
     new SearchEngine();
+
+    // Enhance the navigation
+    enhanceNavigation();
 });
 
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
 const getDocumentationTitle = () => {
     const $link = document.querySelector("head > link[rel=home]");
     if (!$link) {
diff --git a/doc/doc-support/styles/header.less b/doc/doc-support/styles/header.less
index 4b13394cc5fc..48569edd9483 100644
--- a/doc/doc-support/styles/header.less
+++ b/doc/doc-support/styles/header.less
@@ -12,7 +12,7 @@ html > body {
     box-shadow: 0px 3px rgba(100,100,100, 0.3);
     padding: 0;
     padding-left: 1rem;
-    padding-right: 1rem;
+    padding-right: 0.5rem;
 
     table, tr, td, th {
         border: 0;
@@ -56,13 +56,16 @@ html > body {
         td[align] {
             font-size: 0;
         }
-        *[align=center] {
+        th[align=center] {
             display: none;
         }
         td[align=left] a {
             #svg-right-arrow();
             transform: rotate(180deg);
         }
+        td[align=center] a {
+            #svg-up-arrow();
+        }
         td[align=right] a {
             #svg-right-arrow();
         }
diff --git a/doc/doc-support/styles/search.less b/doc/doc-support/styles/search.less
index f90272fd98d6..96cbab56a6d3 100644
--- a/doc/doc-support/styles/search.less
+++ b/doc/doc-support/styles/search.less
@@ -28,27 +28,51 @@ body.with-search {
     .results {
         ul {
             margin: 0;
+            margin-left: -@gutter;
+            margin-right: -@gutter;
         }
 
-        & > li {
+        li {
+            position: relative;
             list-style-type: none;
             margin: 0;
             padding: 0;
-            padding-top: @gutter;
-            &:not(:first-child) {
-                border-top: 1px solid rgba(0, 0, 0, 0.6);
-                margin-top: @gutter;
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
             }
 
             a {
                 font-weight: bold;
                 display: block;
             }
+
+            // We know there's only one <p>, so it's safe to make
+            // this a larger selector.
+            p {
+                margin-bottom: 0;
+            }
         }
         em {
             @_overlap: 0.3rem;
             font-style: italic;
-            background-color: lighten(#7EBAE4, 20%);
+            background-color: lighten(#7EBAE4, 17%);
             padding-left:  @_overlap;
             padding-right: @_overlap;
             margin-left:  -@_overlap;
diff --git a/doc/doc-support/styles/svg.less b/doc/doc-support/styles/svg.less
index 3d7d83f84304..07c389b43312 100644
--- a/doc/doc-support/styles/svg.less
+++ b/doc/doc-support/styles/svg.less
@@ -28,3 +28,7 @@
     // Made by samueldr. Made available under the documentation and the repository license.
     #svg(@SVG_RIGHT_ARROW);
 }
+#svg-up-arrow() {
+    // Made by samueldr. Made available under the documentation and the repository license.
+    #svg(@SVG_UP_ARROW);
+}
diff --git a/doc/doc-support/styles/up-arrow.src.svg b/doc/doc-support/styles/up-arrow.src.svg
new file mode 100644
index 000000000000..274430b6bb99
--- /dev/null
+++ b/doc/doc-support/styles/up-arrow.src.svg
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
diff --git a/doc/doc-support/styles/up-arrow.svg b/doc/doc-support/styles/up-arrow.svg
new file mode 100644
index 000000000000..c7897853d540
--- /dev/null
+++ b/doc/doc-support/styles/up-arrow.svg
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
