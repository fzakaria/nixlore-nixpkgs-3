From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/81] nixpkgs docs: update docbook-index integration
Date: Tue, 03 Sep 2019 17:42:16 +0000
Message-ID: <68020.patch.935da2921477@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/935da2921477b392016374ffffd51fafbe4b3a34
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                   |  2 +-
 doc/doc-support/parameters.xsl |  2 +-
 doc/doc-support/search.js      | 16 +++++-----------
 3 files changed, 7 insertions(+), 13 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index c6ea9cec75b2..e794592d8698 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -46,7 +46,7 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 	docbook-index \
 		./manual-full.xml \
 		./out/html/ \
-		./out/html/index.json
+		./out/html/index.js
 
 	mkdir -p out/html/highlightjs/
 	cp -r highlightjs out/html/
diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index ffade67b0070..69f9fd9f76e7 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -12,7 +12,7 @@
  <xsl:param name="section.autolabel" select="1" />
  <xsl:param name="section.label.includes.component.label" select="1" />
  <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
- <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js'" />
+ <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js ./index.js'" />
  <xsl:param name="xref.with.number.and.title" select="1" />
  <xsl:param name="use.id.as.filename" select="1" />
  <xsl:param name="chunker.output.encoding" select="'UTF-8'" />
diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
index df0dcff9a808..4f4692c68a98 100644
--- a/doc/doc-support/search.js
+++ b/doc/doc-support/search.js
@@ -82,17 +82,11 @@ const SearchEngine = function() {
     initDOM();
 
     // Fetches the search index
-    fetch("index.json")
-        .then((response) => response.json())
-        .then((v) => {
-            self.index = elasticlunr.Index.load(v);
-            self.root.querySelector(".status").innerText = "Ready!";
-            self.root.classList.remove("is-loading");
-
-            // Ensures a query entered while loading is searched.
-            search(self.input.value);
-        })
-    ;
+
+    self.index = elasticlunr.Index.load(window.searchIndexData);
+    self.root.querySelector(".status").innerText = "Ready!";
+    self.root.classList.remove("is-loading");
+    search(self.input.value);
 }
 
 // lifted from rust-lang-nursery/mdBook 84d4063e4a60f0b0fc2058b9f100f91244d60f99
