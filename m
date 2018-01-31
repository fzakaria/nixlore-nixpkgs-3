From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual/options-to-docbook: remove string escaping
Date: Wed, 31 Jan 2018 19:55:52 +0000
Message-ID: <34469.patch.a0f9441d99e8@nixpkgs.nixlore.dev>
In-Reply-To: <34469@nixpkgs.nixlore.dev>
References: <34469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34469/commits/a0f9441d99e87cbd702fa64321fb30a188bfcb89
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes escaping of strings which lead to a false presentation in the
resulting manpages (e.g. "${someExpression}" in an option's default
value resulted in "\${someExpression}" in the manpages) which cannot be copied as is
and thus might be misleading in a manual.

Multiline-strings are now identified by the contained newlines and escaping them
is not necessary as they already have to be escaped in the module's definition.

Co-Authored-By: Franz Pletz <fpletz@fnordicwalking.de>
---
 nixos/doc/manual/options-to-docbook.xsl | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/options-to-docbook.xsl b/nixos/doc/manual/options-to-docbook.xsl
index 5387546b5982..27856ae2b559 100644
--- a/nixos/doc/manual/options-to-docbook.xsl
+++ b/nixos/doc/manual/options-to-docbook.xsl
@@ -116,11 +116,11 @@
 
   <xsl:template match="string">
     <xsl:choose>
-      <xsl:when test="(contains(@value, '&quot;') or contains(@value, '\')) and not(contains(@value, '&#010;'))">
-        <xsl:text>''</xsl:text><xsl:value-of select='str:replace(@value, "${", "&apos;&apos;${")' /><xsl:text>''</xsl:text>
+      <xsl:when test="contains(@value, '&#xA;')">
+        <xsl:text>''</xsl:text><xsl:value-of select='@value' /><xsl:text>''</xsl:text>
       </xsl:when>
       <xsl:otherwise>
-        <xsl:text>"</xsl:text><xsl:value-of select="str:replace(str:replace(str:replace(str:replace(@value, '\', '\\'), '&quot;', '\&quot;'), '&#010;', '\n'), '$', '\$')" /><xsl:text>"</xsl:text>
+        <xsl:text>"</xsl:text><xsl:value-of select="@value" /><xsl:text>"</xsl:text>
       </xsl:otherwise>
     </xsl:choose>
   </xsl:template>
