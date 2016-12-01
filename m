From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] options.nix showOption: include some hardcodes
Date: Thu, 01 Dec 2016 16:42:59 +0000
Message-ID: <20839.patch.581c4974a446@nixpkgs.nixlore.dev>
In-Reply-To: <20839@nixpkgs.nixlore.dev>
References: <20839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20839/commits/581c4974a446379f9d03d801c67378ff9212742c
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are used in manual in a special way.
Also, fix manual generation.
---
 lib/options.nix                         | 3 ++-
 nixos/doc/manual/options-to-docbook.xsl | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index e5000a6877c9..74c1dcee32c6 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -132,7 +132,8 @@ rec {
     # adds qoutes when string isn't valid nix identifier
     # https://github.com/NixOS/nix/blob/a5e761dddb6b090b233aebe29dc30ebfbc058dab/src/libexpr/lexer.l#L87
     quotesWhenNeeded = x:
-      if builtins.match ''[a-zA-Z\_][a-zA-Z0-9\_\'\-]*'' x != null
+      if x == "<name>" || x == "<name?>" || x == "*"  # special cases needed for documentation
+          || builtins.match ''[a-zA-Z\_][a-zA-Z0-9\_\'\-]*'' x != null
         then x
         else "\"" + (lib.escape [ "\"" ] x) + "\"";
   in concatMapStringsSep "." quotesWhenNeeded;
diff --git a/nixos/doc/manual/options-to-docbook.xsl b/nixos/doc/manual/options-to-docbook.xsl
index 7b45b233ab2a..aa2088f0e20a 100644
--- a/nixos/doc/manual/options-to-docbook.xsl
+++ b/nixos/doc/manual/options-to-docbook.xsl
@@ -19,7 +19,7 @@
       <variablelist>
 
         <xsl:for-each select="attrs">
-          <xsl:variable name="id" select="concat('opt-', str:replace(str:replace(str:replace(str:replace(attr[@name = 'name']/string/@value, '*', '_'), '&lt;', '_'), '>', '_'), '?', '_'))" />
+          <xsl:variable name="id" select="concat('opt-', str:replace(str:replace(str:replace(str:replace(str:replace(attr[@name = 'name']/string/@value, '*', '_'), '&lt;', '_'), '>', '_'), '?', '_'), '&quot;', '_'))" />
           <varlistentry>
             <term xlink:href="#{$id}">
               <xsl:attribute name="xml:id"><xsl:value-of select="$id"/></xsl:attribute>
