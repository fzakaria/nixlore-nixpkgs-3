From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/81] nix-doc-tools: dupe xmlformat (wip)
Date: Tue, 03 Sep 2019 17:42:31 +0000
Message-ID: <68020.patch.42117ad169ec@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/42117ad169ecb54230ad59a38b6a50008818b152
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix    | 12 ++--
 pkgs/tools/misc/nix-doc-tools/xmlformat.conf | 73 ++++++++++++++++++++
 2 files changed, 81 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/misc/nix-doc-tools/xmlformat.conf

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 782a3809c9d3..c5c0dc88329d 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -83,7 +83,7 @@ let
       ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
       ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
 
-      ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
+      ln -s ${./xmlformat.conf} ./xmlformat.conf
       ln -s ${documentation-highlighter} ./highlightjs
 
       ln -s ${./search.js} ./search.js
@@ -95,7 +95,11 @@ let
     )
     mv result $out
   '';
-in buildEnv {
-  name = "docs-tooling";
-  paths = [ standard-tools ];
+in
+{ name
+, extra-paths ? []
+}:
+buildEnv {
+  name = "docs-tooling-${name}";
+  paths = [ standard-tools ] ++ extra-paths;
 }
diff --git a/pkgs/tools/misc/nix-doc-tools/xmlformat.conf b/pkgs/tools/misc/nix-doc-tools/xmlformat.conf
new file mode 100644
index 000000000000..4a565c8465bc
--- /dev/null
+++ b/pkgs/tools/misc/nix-doc-tools/xmlformat.conf
@@ -0,0 +1,73 @@
+#
+# DocBook Configuration file for "xmlformat"
+# see http://www.kitebird.com/software/xmlformat/
+# 10 Sept. 2004
+#
+
+# Only block elements
+ackno address appendix article biblioentry bibliography bibliomixed \
+biblioset blockquote book bridgehead callout calloutlist caption caution \
+chapter chapterinfo classsynopsis cmdsynopsis colophon constraintdef \
+constructorsynopsis dedication destructorsynopsis entry epigraph equation example \
+figure formalpara funcsynopsis glossary glossdef glossdiv glossentry glosslist \
+glosssee glossseealso graphic graphicco highlights imageobjectco important \
+index indexdiv indexentry indexinfo info informalequation informalexample \
+informalfigure informaltable legalnotice literallayout lot lotentry mediaobject \
+mediaobjectco msgmain msgset note orderedlist para part preface primaryie \
+procedure qandadiv qandaentry qandaset refentry refentrytitle reference \
+refnamediv refsect1 refsect2 refsect3 refsection revhistory screenshot sect1 \
+sect2 sect3 sect4 sect5 section seglistitem set setindex sidebar simpara \
+simplesect step substeps synopfragment synopsis table term title \
+toc variablelist varlistentry warning itemizedlist listitem \
+footnote colspec partintro row simplelist subtitle tbody tgroup thead tip
+  format      block
+  normalize   no
+
+
+#appendix bibliography chapter glossary preface reference
+#  element-break   3
+
+sect1 section
+  element-break   2
+
+
+#
+para abstract
+  format       block
+  entry-break  1
+  exit-break   1
+  normalize    yes
+  wrap-length  79
+
+title
+  format       block
+  normalize = yes
+  entry-break = 0
+  exit-break = 0
+
+# Inline elements
+abbrev accel acronym action application citation citebiblioid citerefentry citetitle \
+classname co code command computeroutput constant country database date email emphasis \
+envar errorcode errorname errortext errortype exceptionname fax filename \
+firstname firstterm footnoteref foreignphrase funcdef funcparams function \
+glossterm group guibutton guiicon guilabel guimenu guimenuitem guisubmenu \
+hardware holder honorific indexterm inlineequation inlinegraphic inlinemediaobject \
+interface interfacename \
+keycap keycode keycombo keysym lineage link literal manvolnum markup medialabel \
+menuchoice methodname methodparam modifier mousebutton olink ooclass ooexception \
+oointerface option optional otheraddr othername package paramdef parameter personname \
+phrase pob postcode productname prompt property quote refpurpose replaceable \
+returnvalue revnumber sgmltag state street structfield structname subscript \
+superscript surname symbol systemitem token trademark type ulink userinput \
+uri varargs varname void wordasword xref year mathphrase member tag
+  format       inline
+
+programlisting screen
+  format       verbatim
+  entry-break = 0
+  exit-break = 0
+
+# This is needed so that the spacing inside those tags is kept.
+term cmdsynopsis arg
+  normalize yes
+  format    block
