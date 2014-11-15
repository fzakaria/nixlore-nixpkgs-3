From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trim whitespace for screen and programlisting elements in manual
Date: Sat, 15 Nov 2014 19:20:21 +0000
Message-ID: <4996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4996
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use something like:
```
<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="docbook-xsl/lib/lib.xsl" />

  <xsl:output method="xml" version="1.0" encoding="utf-8" standalone="no"/>

<xsl:template
match="programlisting/node()[1][self::text()][following-sibling::node()]">
 <xsl:call-template name="trim-left">
  <xsl:with-param name="contents" select="."/>
 </xsl:call-template>
</xsl:template>

<xsl:template match="programlisting/node()[position() =
last()][self::text()][preceding-sibling::node()]">
 <xsl:call-template name="trim-right">
  <xsl:with-param name="contents" select="."/>
 </xsl:call-template>
</xsl:template>

<xsl:template match="programlisting/node()[position() = 1 and position() =
last()][self::text()]"
            priority="1">
 <xsl:call-template name="trim.text">
  <xsl:with-param name="contents" select="."/>
 </xsl:call-template>
</xsl:template>

</xsl:stylesheet>
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4996
