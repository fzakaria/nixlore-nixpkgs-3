From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools: configure.ac:62: error: required file './ltmain.sh' not found
Date: Tue, 21 Jul 2015 07:23:46 +0000
Message-ID: <8905.c123197382@nixpkgs.nixlore.dev>
In-Reply-To: <8905@nixpkgs.nixlore.dev>
References: <8905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8905#issuecomment-123197382
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build passed when I allowed shebang patch for libtool, but according to the comments in expression, this should not be done. 

```
diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index 5d27b46..2db77ff 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {

   # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
   # "fixed" path in generated files!
-  dontPatchShebangs = true;
+  # dontPatchShebangs = true;

   # XXX: The GNU ld wrapper does all sorts of nasty things wrt. RPATH, which
   # leads to the failure of a number of tests.
```
