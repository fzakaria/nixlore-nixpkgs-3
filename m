From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/81] docs makefile: ensure every page has at least one(lol) toc
Date: Tue, 03 Sep 2019 17:41:57 +0000
Message-ID: <68020.patch.0ac8e52b0e7e@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/0ac8e52b0e7e842f3747ff46358bc530ba399d78
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/Makefile b/doc/Makefile
index 23b9fce349bf..a052435f4312 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -36,6 +36,11 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 		doc-support/result/chunk-xhtml.xsl \
 		./manual-full.xml
 
+	# Assert that every generated HTML file has a ToC
+	for f in $$(find ./out/html -name '*.html'); do \
+		grep -q 'class="toc"' "$$f"; \
+	done
+
 	cp doc-support/result/elasticlunr/elasticlunr.min.js out/html/
 	cp doc-support/result/search.js out/html/
 	/home/grahamc/projects/github.com/grahamc/docbook-index/target/debug/docbook-index \
