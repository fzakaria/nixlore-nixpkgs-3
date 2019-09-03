From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/81] Swap from dd/dt to ul/li
Date: Tue, 03 Sep 2019 17:42:01 +0000
Message-ID: <68020.patch.22384e79f35b@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/22384e79f35b71ae0e8eb10c96b9f750ccf715ea
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index 43c56e8331a6..9086646853b6 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -3,6 +3,12 @@
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:d="http://docbook.org/ns/docbook"
  version="1.0">
+ <!--
+  `ul` option puts the `ul` underneat the parent's `li`, whereas `dd` and `dt` (default)
+   puts the list of child articles in a peer to the parent. Using ul is easier to target
+   with pure CSS.
+ -->
+ <xsl:param name="toc.list.type" select="'ul'" />
  <xsl:param name="section.autolabel" select="1" />
  <xsl:param name="section.label.includes.component.label" select="1" />
  <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
