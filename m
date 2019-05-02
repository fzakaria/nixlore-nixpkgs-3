From: "Markus Schmidl" <markus.schmidl@ymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook-xsl: update patch
Date: Thu, 02 May 2019 01:21:02 +0000
Message-ID: <60696.patch.2fbd3d34fbb3@nixpkgs.nixlore.dev>
In-Reply-To: <60696@nixpkgs.nixlore.dev>
References: <60696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60696/commits/2fbd3d34fbb39473c9fc91db79b3988cdb9081e5
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stylesheets/xslt/docbook-xsl/default.nix  |  8 +------
 .../docbook-xsl/docbook-xsl-infinite.patch    | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/docbook-xsl-infinite.patch

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index ef7b1f93d74e..94d4a1bba893 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -47,13 +47,7 @@ in {
     pname = "docbook-xsl";
     sha256 = "0s59lihif2fr7rznckxr2kfyrvkirv76r1zvidp9b5mj28p4apvj";
 
-    patches = [(fetchpatch {
-      name = "potential-infinite-template-recursion.patch";
-      url = "https://src.fedoraproject.org/cgit/rpms/docbook-style-xsl.git/"
-          + "plain/docbook-style-xsl-non-recursive-string-subst.patch?id=bf9e5d16fd";
-      sha256 = "1pfb468bsj3j879ip0950waih0r1s6rzfbm2p70glbz0g3903p7h";
-      stripLen = "1";
-    })];
+    patches = [ ./docbook-xsl-infinite.patch ];
 
   };
 
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/docbook-xsl-infinite.patch b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/docbook-xsl-infinite.patch
new file mode 100644
index 000000000000..8c6b28d8a488
--- /dev/null
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/docbook-xsl-infinite.patch
@@ -0,0 +1,24 @@
+--- a/lib/lib.xsl	2013-09-04 20:09:43.000000000 +0200
++++ b/lib/lib.xsl	2019-05-02 00:23:45.153009947 +0200
+@@ -10,7 +10,10 @@
+      This module implements DTD-independent functions
+ 
+      ******************************************************************** -->
+-<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
++<xsl:stylesheet exclude-result-prefixes="d" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
++								xmlns:d="http://docbook.org/ns/docbook"
++								xmlns:str="http://exslt.org/strings"
++								version="1.0">
+ 
+ <xsl:template name="dot.count">
+   <!-- Returns the number of "." characters in a string -->
+@@ -56,6 +59,9 @@
+   <xsl:param name="replacement"/>
+ 
+   <xsl:choose>
++		<xsl:when test="function-available('str:replace')">
++			<xsl:value-of select="str:replace($string, string($target), string($replacement))"/>
++		</xsl:when>
+     <xsl:when test="contains($string, $target)">
+       <xsl:variable name="rest">
+         <xsl:call-template name="string.subst">
