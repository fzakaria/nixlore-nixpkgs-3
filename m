From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/81] docs: initial search hacks
Date: Tue, 03 Sep 2019 17:41:48 +0000
Message-ID: <68020.patch.0fbeb7d2ce2c@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/0fbeb7d2ce2cec98d77b2237a81a1e408e449ef2
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                   |  4 ++++
 doc/doc-support/default.nix    | 16 +++++++++++++-
 doc/doc-support/parameters.xml |  2 +-
 doc/doc-support/search.js      | 38 ++++++++++++++++++++++++++++++++++
 4 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 doc/doc-support/search.js

diff --git a/doc/Makefile b/doc/Makefile
index e7ca31b20d71..25b135fd9807 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -36,6 +36,10 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 		doc-support/result/xhtml.xsl \
 		./manual-full.xml
 
+	cp doc-support/result/elasticlunr/elasticlunr.min.js out/html/
+	cp doc-support/result/search.js out/html/
+	cp doc-support/result/index.json out/html/
+
 	mkdir -p out/html/highlightjs/
 	cp -r highlightjs out/html/
 
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 53990b677196..ab05a86f0c6d 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -19,10 +19,20 @@ let
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
+      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunk.xsl" />
       <xsl:import href="${./parameters.xml}"/>
     </xsl:stylesheet>
   '';
+
+  elasticlunr = pkgs.fetchFromGitHub {
+    owner = "weixsong";
+    repo = "elasticlunr.js";
+    # 2019-07-04
+    rev = "c468634165ecace8281f487a8f0e301a6880473b";
+    sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
+  };
+
+  index =
 in pkgs.runCommand "doc-support" {}
 ''
   mkdir result
@@ -39,6 +49,10 @@ in pkgs.runCommand "doc-support" {}
     ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
     ln -s ${pkgs.documentation-highlighter} ./highlightjs
 
+    ln -s ${./search.js} ./search.js
+    ln -s ${elasticlunr} ./elasticlunr
+    ln -s ${index} ./index.json
+
     echo -n "${version}" > ./version
   )
   mv result $out
diff --git a/doc/doc-support/parameters.xml b/doc/doc-support/parameters.xml
index bc13e2b70dec..957fea3df488 100644
--- a/doc/doc-support/parameters.xml
+++ b/doc/doc-support/parameters.xml
@@ -5,7 +5,7 @@
  <xsl:param name="section.autolabel" select="1" />
  <xsl:param name="section.label.includes.component.label" select="1" />
  <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
- <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js'" />
+ <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js'" />
  <xsl:param name="xref.with.number.and.title" select="1" />
  <xsl:param name="use.id.as.filename" select="1" />
  <xsl:param name="toc.section.depth" select="3" />
diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
new file mode 100644
index 000000000000..8e1ae0dc6c30
--- /dev/null
+++ b/doc/doc-support/search.js
@@ -0,0 +1,38 @@
+window.onload = function() {
+    surround = document.createElement("div");
+    surround.innerHTML = `
+    <div id='searchstatus'>LOADING...</div>
+    <form>
+      <input type='search' onkeyup='dosort(this.value);' />
+    </form>
+    <h2>search results for <tt id='searchterm'>(nothing)</tt></h2>
+    <div id='searchresult'></div>
+    <div class='navheader'>`;
+    document.getElementsByTagName("body")[0].prepend(surround);
+
+fetch("index.json")
+    .then(response => response.json())
+    .then(v => window.index = elasticlunr.Index.load(v))
+    .then(v => document.getElementById("searchstatus").innerText = "Ready!")
+/*index = elasticlunr.Index.load(window.v)*/
+
+}
+
+function removeChildren(elem) {
+    while (elem.firstChild) {
+        elem.removeChild(elem.firstChild);
+    }
+}
+
+function dosort(term) {
+    searchresults = document.getElementById("searchresult")
+    searchterm = document.getElementById("searchterm")
+    result = window.index.search(term);
+    removeChildren(searchresults);
+    for(var i = 0; i < result.length ; i++){
+        var resultElem = document.createElement('li');
+        resultElem.innerHTML = '<a href="' + result[i].ref + '">' + result[i].doc.title + '</a>';
+        searchresults.appendChild(resultElem);
+    }
+    searchterm.innerText = term;
+}
