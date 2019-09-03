From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/81] nix-doc-tools Document what the make.toc override does differently
Date: Tue, 03 Sep 2019 17:43:04 +0000
Message-ID: <68020.patch.38207fbf3e7a@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/38207fbf3e7abb2ddeb14dc40041cde130306dda
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/parameters.xsl | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/parameters.xsl b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
index 6c1bd8cbbb34..dd111e7a01f7 100644
--- a/pkgs/tools/misc/nix-doc-tools/parameters.xsl
+++ b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
@@ -30,8 +30,14 @@
  -->
  <xsl:param name="generate.section.toc.level" select="1" />
 
-<!-- <xsl:param name="qanda.in.toc" select="1" />-->
-<xsl:template name="make.toc">
+<!-- Based off of:
+ https://github.com/docbook/xslt10-stylesheets/blob/release/1.79.2/xsl/html/autotoc.xsl#L30-L123
+Major changes:
+
+ * `root-nodes` is set selected from `/`, and is used instead of `nodes`
+   when generating the toc.
+ -->
+ <xsl:template name="make.toc">
   <xsl:param name="toc-context" select="."/>
   <xsl:param name="toc.title.p" select="true()"/>
   <xsl:param name="nodes" select="/NOT-AN-ELEMENT"/>
