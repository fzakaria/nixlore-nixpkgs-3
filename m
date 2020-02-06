From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnash: fix build with pangox-compat
Date: Thu, 06 Feb 2020 22:49:51 +0000
Message-ID: <79385.c583149613@nixpkgs.nixlore.dev>
In-Reply-To: <79385@nixpkgs.nixlore.dev>
References: <79385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79385#issuecomment-583149613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch seems to be sufficient:

```patch
diff --git a/macros/pango.m4 b/macros/pango.m4
index 96f0457e2..6f24eb2a2 100644
--- a/macros/pango.m4
+++ b/macros/pango.m4
@@ -34,7 +34,7 @@ AC_DEFUN([GNASH_PATH_PANGO],
   if test x$windows = xyes; then
     pango_pkg=pangowin32
   else
-    pango_pkg=pangox
+    pango_pkg=pango
   fi
 
   if test x$cross_compiling = xno; then

```

Probably easier than cleaning up the build system of the pango cruft.
