From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/81] nix-doc-tools: Disable universal toc override since it is too slow.
Date: Tue, 03 Sep 2019 17:43:05 +0000
Message-ID: <68020.patch.72d2e0f0f489@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/72d2e0f0f489c6736eff6440e40e359c0f4c61bf
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/parameters.xsl | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/parameters.xsl b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
index dd111e7a01f7..96fa3fab9062 100644
--- a/pkgs/tools/misc/nix-doc-tools/parameters.xsl
+++ b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
@@ -36,7 +36,9 @@ Major changes:
 
  * `root-nodes` is set selected from `/`, and is used instead of `nodes`
    when generating the toc.
- -->
+-->
+<!--
+TODO !!! WAY SLOW
  <xsl:template name="make.toc">
   <xsl:param name="toc-context" select="."/>
   <xsl:param name="toc.title.p" select="true()"/>
@@ -132,7 +134,7 @@ Major changes:
    </xsl:otherwise>
   </xsl:choose>
  </xsl:template>
-
+-->
 
 
  <xsl:template name="toc.contexutalization.classes">
