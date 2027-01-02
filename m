From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fim: 0.7 -> 0.8.1
Date: Sat, 02 Jan 2027 16:08:39 +0000
Message-ID: <610669.patch.906e73a95b68@nixpkgs.nixlore.dev>
In-Reply-To: <610669@nixpkgs.nixlore.dev>
References: <610669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610669/commits/906e73a95b680aadbf03c7a675df422d7256cb49
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Qwen4 35B A3B)
---
 pkgs/by-name/fi/fim/native-tools.patch | 26 --------------------------
 pkgs/by-name/fi/fim/package.nix        | 22 ++++++++--------------
 2 files changed, 8 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/fi/fim/native-tools.patch

diff --git a/pkgs/by-name/fi/fim/native-tools.patch b/pkgs/by-name/fi/fim/native-tools.patch
deleted file mode 100644
index 643e535dbd2c..000000000000
--- a/pkgs/by-name/fi/fim/native-tools.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/doc/Makefile.in b/doc/Makefile.in
-index be8ebe5..13ae676 100644
---- a/doc/Makefile.in
-+++ b/doc/Makefile.in
-@@ -684,7 +684,7 @@ fimgs.man.html: fimgs.man
- 	if test ! -s $@ ; then $(MAN2TXT) ./$< > $<.txt && $(srcdir)/vim2html.pl tags $<.txt && mv $<.txt.html $@ ; fi
- 
- doctags$(EXEEXT): doctags.c
--	        $(CC) -o $@ $<
-+	        @cc_for_build@ -o $@ $<
- 
- #clean:
- #	        $(RM) -f  doctags.o doctags$(EXEEXT) FIM.html tags fim-stylesheet.css fim.man.html fimgs.man.html
-diff --git a/src/Makefile.in b/src/Makefile.in
-index 76f5e1e..027159c 100644
---- a/src/Makefile.in
-+++ b/src/Makefile.in
-@@ -1132,7 +1132,7 @@ help-acm.cpp: fim.h
- 	$(ECHO) '//#endif' >> $@
- 
- b2ba$(EXEEXT): b2ba.c
--	$(CC) -o $@ $<
-+	@cc_for_build@ -o $@ $<
- 
- @FIM_WANT_CUSTOM_HARDCODED_CONSOLEFONT_TRUE@@HAVE_RUNNABLE_TESTS_TRUE@default_font_byte_array.h: $(FIM_CUSTOM_HARDCODED_CONSOLEFONT) b2ba$(EXEEXT)
- @FIM_WANT_CUSTOM_HARDCODED_CONSOLEFONT_TRUE@@HAVE_RUNNABLE_TESTS_TRUE@	./b2ba$(EXEEXT) < $< > $@
diff --git a/pkgs/by-name/fi/fim/package.nix b/pkgs/by-name/fi/fim/package.nix
index bde5aa6357bc..858f1b9aee56 100644
--- a/pkgs/by-name/fi/fim/package.nix
+++ b/pkgs/by-name/fi/fim/package.nix
@@ -4,7 +4,6 @@
   autoconf,
   automake,
   pkg-config,
-  replaceVars,
   lib,
   perl,
   flex,
@@ -32,25 +31,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fim";
-  version = "0.7";
+  version = "0.8.1";
 
   src = fetchurl {
-    url = "mirror://savannah/fbi-improved/fim-${finalAttrs.version}-trunk.tar.gz";
-    sha256 = "sha256-/p7bjeZM46DJOQ9sgtebhkNpBPj2RJYY3dMXhzHnNmg=";
+    url = "mirror://savannah/fbi-improved/fim-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-QwYGaUzCcQZbdWlff3YVrokZBS8U3+shpqI/IlKBDM4=";
   };
 
-  patches = [
-    # build tools with a build compiler
-    (replaceVars ./native-tools.patch {
-      cc_for_build = lib.getExe buildPackages.stdenv.cc;
-      # patch context
-      FIM_WANT_CUSTOM_HARDCODED_CONSOLEFONT_TRUE = null;
-      HAVE_RUNNABLE_TESTS_TRUE = null;
-    })
-  ];
-
   postPatch = ''
     patchShebangs --build doc/vim2html.pl
+
+    # build tools with a build compiler
+    substituteInPlace doc/Makefile.in src/Makefile.in \
+      --replace-fail '$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o $@ $<' \
+        '${lib.getExe buildPackages.stdenv.cc} -o $@ $<'
   '';
 
   nativeBuildInputs = [
