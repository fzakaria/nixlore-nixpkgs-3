From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docbook_xsl: path URL is no longer valid
Date: Fri, 26 Apr 2019 12:45:36 +0000
Message-ID: <60259.c487043906@nixpkgs.nixlore.dev>
In-Reply-To: <60259@nixpkgs.nixlore.dev>
References: <60259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60259#issuecomment-487043906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ git log docbook-style-xsl-non-recursive-string-subst.patch 
commit e3ae7a97ed1d185594dd35954e1a02196afb205a
Author: Ondřej Vašík <ovasik@redhat.com>
Date:   Fri Oct 6 11:04:17 2017 +0200

    Fix the patch

commit bf9e5d16fdcf7597e223264edc87c671e2a7c09a
Author: Alexander Bokovoy <abokovoy@redhat.com>
Date:   Wed Sep 13 16:25:32 2017 +0300

    Use non-recursive string.subst
    
    The patch comes from Debian:
    https://anonscm.debian.org/cgit/collab-maint/docbook-xsl.git/tree/debian/patches/765567_non-recursive_string_subst.patch

$ git show e3ae7a97ed 
commit e3ae7a97ed1d185594dd35954e1a02196afb205a
Author: Ondřej Vašík <ovasik@redhat.com>
Date:   Fri Oct 6 11:04:17 2017 +0200

    Fix the patch

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
modified: docbook-style-xsl-non-recursive-string-subst.patch
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
@ docbook-style-xsl-non-recursive-string-subst.patch:10 @ Bug-Debian: https://bugs.debian.org/750593
--- docbook-xsl-1.78.1+dfsg.orig/docbook-xsl/lib/lib.xsl
+++ docbook-xsl-1.78.1+dfsg/docbook-xsl/lib/lib.xsl
@@ -10,7 +10,10 @@
 
      This module implements DTD-independent functions
 
      ******************************************************************** -->
-<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
+<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-     ******************************************************************** --><xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
+     ******************************************************************** --><xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+                xmlns:str="http://exslt.org/strings"
+                exclude-result-prefixes="str"
+                version="1.0">

```
