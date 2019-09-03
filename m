From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/81] nix-doc-tools: Handle meta viewport in xsl
Date: Tue, 03 Sep 2019 17:42:53 +0000
Message-ID: <68020.patch.d2e79ba8d640@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/d2e79ba8d6400703f3bda5f7f87ed79346add87b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/docs.js        | 7 -------
 pkgs/tools/misc/nix-doc-tools/parameters.xsl | 3 +++
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/docs.js b/pkgs/tools/misc/nix-doc-tools/docs.js
index e097fa3e5dba..de4b7844b4a7 100644
--- a/pkgs/tools/misc/nix-doc-tools/docs.js
+++ b/pkgs/tools/misc/nix-doc-tools/docs.js
@@ -6,13 +6,6 @@ document.addEventListener("DOMContentLoaded", function(event) {
     // Allows applying rules that would break usability without JS
     $body.classList.add("with-javascript");
 
-    // Adds the expected viewport tag dynamically.
-    // This is because the current docbook output will not add one.
-    const metaTag = document.createElement("meta");
-    metaTag.name = "viewport";
-    metaTag.content = "width=device-width, initial-scale=1";
-    document.querySelector("head").appendChild(metaTag);
-
     // Adds the search engine
     new SearchEngine();
 
diff --git a/pkgs/tools/misc/nix-doc-tools/parameters.xsl b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
index d1fd6c5992d7..1401c2c6d56a 100644
--- a/pkgs/tools/misc/nix-doc-tools/parameters.xsl
+++ b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
@@ -19,6 +19,9 @@
  <xsl:param name="toc.section.depth" select="99" />
  <xsl:param name="admon.style" select="''" />
  <xsl:param name="callout.graphics.extension" select="'.svg'" />
+ <xsl:template name="user.head.content">
+  <meta name="viewport" content="width=device-width, initial-scale=1" />
+ </xsl:template>
  <!--
   Interacts with chunking to make sure each chunk (ie: .html output file)
   gets a ToC.
