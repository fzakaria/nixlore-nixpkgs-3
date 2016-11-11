From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetex: Remove
Date: Fri, 11 Nov 2016 20:44:57 +0000
Message-ID: <20349.patch.53d9eae40a35@nixpkgs.nixlore.dev>
In-Reply-To: <20349@nixpkgs.nixlore.dev>
References: <20349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20349/commits/53d9eae40a35058104bc92f45475ae2925ec13fb
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/tetex/clang.patch  | 13 ---
 pkgs/tools/typesetting/tex/tetex/default.nix  | 56 -----------
 .../typesetting/tex/tetex/environment.patch   | 35 -------
 .../tools/typesetting/tex/tetex/getline.patch | 96 -------------------
 .../tools/typesetting/tex/tetex/setup-hook.sh |  7 --
 pkgs/top-level/all-packages.nix               |  2 -
 6 files changed, 209 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/clang.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/default.nix
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/environment.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/getline.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/setup-hook.sh

diff --git a/pkgs/tools/typesetting/tex/tetex/clang.patch b/pkgs/tools/typesetting/tex/tetex/clang.patch
deleted file mode 100644
index 50d83f624437..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/clang.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/texk/ps2pkm/type1.c b/texk/ps2pkm/type1.c
-index 027bf1f..4dcbad0 100644
---- a/texk/ps2pkm/type1.c
-+++ b/texk/ps2pkm/type1.c
-@@ -800,7 +800,7 @@ static void PSFakePush(Num)
- static DOUBLE PSFakePop ()
- {
-   if (PSFakeTop >= 0) return(PSFakeStack[PSFakeTop--]);
--  else Error0("PSFakePop : Stack empty\n");
-+  else { CC; IfTrace0(TRUE, "PSFakePop : Stack empty\n"); errflag = TRUE; return 0; }
-   /*NOTREACHED*/
- }
-  
diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
deleted file mode 100644
index c3d226a2acb0..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ stdenv, fetchurl, flex, bison, zlib, libpng, ncurses, ed, automake }:
-
-stdenv.mkDerivation {
-  name = "tetex-3.0";
-
-  src = fetchurl {
-    url = ftp://cam.ctan.org/tex-archive/systems/unix/teTeX/current/distrib/tetex-src-3.0.tar.gz;
-    md5 = "944a4641e79e61043fdaf8f38ecbb4b3";
-  };
-
-  texmf = fetchurl {
-    url = ftp://cam.ctan.org/tex-archive/systems/unix/teTeX/current/distrib/tetex-texmf-3.0.tar.gz;
-    md5 = "11aa15c8d3e28ee7815e0d5fcdf43fd4";
-  };
-
-  buildInputs = [ flex bison zlib libpng ncurses ed ];
-
-  hardeningDisable = [ "format" ];
-
-  # fixes "error: conflicting types for 'calloc'", etc.
-  preBuild = stdenv.lib.optionalString stdenv.isDarwin ''
-    sed -i 57d texk/kpathsea/c-std.h
-  '';
-
-  preConfigure = if stdenv.isCygwin then ''
-    find ./ -name "config.guess" -exec rm {} \; -exec ln -s ${automake}/share/automake-*/config.guess {} \;
-  '' else null;
-
-  patches = [ ./environment.patch ./getline.patch ./clang.patch ];
-
-  setupHook = ./setup-hook.sh;
-
-  configureFlags =
-    [ "--disable-multiplatform" "--without-x11" "--without-xdvik"
-      "--without-oxdvik" "--without-texinfo" "--without-texi2html"
-      "--with-system-zlib" "--with-system-pnglib" "--with-system-ncurses" ]
-    # couldn't get gsftopk working on darwin
-    ++ stdenv.lib.optional stdenv.isDarwin "--without-gsftopk";
-
-  postUnpack = ''
-    mkdir -p $out/share/texmf
-    mkdir -p $out/share/texmf-dist
-    gunzip < $texmf | (cd $out/share/texmf-dist && tar xvf -)
-
-    substituteInPlace ./tetex-src-3.0/configure --replace /usr/bin/install $(type -P install)
-  '';
-
-  meta = with stdenv.lib; {
-    description  = "A full-featured (La)TeX distribution";
-    homepage     = http://www.tug.org/tetex/;
-    matintainers = with maintainers; [ lovek323 ];
-    platforms    = platforms.unix;
-    hydraPlatforms = [];
-  };
-}
-
diff --git a/pkgs/tools/typesetting/tex/tetex/environment.patch b/pkgs/tools/typesetting/tex/tetex/environment.patch
deleted file mode 100644
index 6e652849b773..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/environment.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tetex-src-3.0/texk/kpathsea/texmf.in-teTeX
-*** tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:33:11.000000000 +0100
---- tetex-src-3.0/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:38:35.000000000 +0100
-***************
-*** 104,109 ****
---- 104,115 ----
-  %   TEXMFCONFIG = @texmf@-config
-  TEXMFCONFIG = $HOME/.texmf-config
-  
-+ % TEXMFNIX is supposed to be unset. It's used by the Nix
-+ % system to add trees during the build of nix-expressions.
-+ 
-+ % TEXMFNIXHOME, for packages in the user environment.
-+ TEXMFNIXHOME = $HOME/.nix-profile/share/texmf-nix
-+ 
-  % Now, list all the texmf trees. If you have multiple trees you can
-  % use shell brace notation, like this:
-  %   TEXMF = {$TEXMFHOME,!!$TEXMFLOCAL,!!$TEXMFMAIN}
-***************
-*** 111,117 ****
-  %
-  % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
-  % explicitly and before all other trees.
-! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
-  
-  % The system trees.  These are the trees that are shared by all the users.
-  SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
---- 117,123 ----
-  %
-  % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
-  % explicitly and before all other trees.
-! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFNIX,$TEXMFHOME,$TEXMFNIXHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
-  
-  % The system trees.  These are the trees that are shared by all the users.
-  SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
diff --git a/pkgs/tools/typesetting/tex/tetex/getline.patch b/pkgs/tools/typesetting/tex/tetex/getline.patch
deleted file mode 100644
index c82c1b3ac360..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/getline.patch
+++ /dev/null
@@ -1,96 +0,0 @@
-Glibc 2.10 has a `getline' symbol that clashes with teTeX's.
-Taken from http://lists.ibiblio.org/pipermail/sm-commit/2009-July/024831.html
-
-diff -rc -x '*~' tetex-src-3.0-orig/texk/dvipsk/afm2tfm.c tetex-src-3.0/texk/dvipsk/afm2tfm.c
-*** tetex-src-3.0-orig/texk/dvipsk/afm2tfm.c	2005-01-30 14:17:09.000000000 +0100
---- tetex-src-3.0/texk/dvipsk/afm2tfm.c	2010-02-03 13:50:21.000000000 +0100
-***************
-*** 257,263 ****
-  }
-  
-  int
-! getline P1H(void) {
-     register char *p ;
-     register int c ;
-  
---- 257,263 ----
-  }
-  
-  int
-! tetex_getline P1H(void) {
-     register char *p ;
-     register int c ;
-  
-***************
-*** 606,612 ****
-     ai = newchar() ;
-     ai->adobenum = -1 ;
-     ai->adobename = "||" ; /* boundary character name */
-!    while (getline()) {
-        switch(interest(paramstring())) {
-  case FontName:
-           fontname = paramnewstring() ;
---- 606,612 ----
-     ai = newchar() ;
-     ai->adobenum = -1 ;
-     ai->adobename = "||" ; /* boundary character name */
-!    while (tetex_getline()) {
-        switch(interest(paramstring())) {
-  case FontName:
-           fontname = paramnewstring() ;
-***************
-*** 1882,1888 ****
-  
-     while (1) {
-        while (param == 0 || *param == 0) {
-!          if (getline() == 0)
-              error("! premature end in encoding file") ;
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
---- 1882,1888 ----
-  
-     while (1) {
-        while (param == 0 || *param == 0) {
-!          if (tetex_getline() == 0)
-              error("! premature end in encoding file") ;
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
-***************
-*** 1973,1979 ****
-        p = gettoken() ;
-        if (strcmp(p, "]"))
-           error("! token 258 in encoding must be make-array (])") ;
-!       while (getline()) {
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
-                 if (ignoreligkern == 0)
---- 1973,1979 ----
-        p = gettoken() ;
-        if (strcmp(p, "]"))
-           error("! token 258 in encoding must be make-array (])") ;
-!       while (tetex_getline()) {
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
-                 if (ignoreligkern == 0)
-diff -rc -x '*~' tetex-src-3.0-orig/texk/web2c/cpascal.h tetex-src-3.0/texk/web2c/cpascal.h
-*** tetex-src-3.0-orig/texk/web2c/cpascal.h	2004-08-28 22:49:59.000000000 +0200
---- tetex-src-3.0/texk/web2c/cpascal.h	2010-02-03 13:51:04.000000000 +0100
-***************
-*** 240,245 ****
---- 240,255 ----
-  #undef getname
-  #define getname vms_getname
-  #endif
-+ 
-+ /* Apparently POSIX 2008 has getline and glibc 2.9.90 exports it.
-+  *    tangle, weave, et al. use that symbol; try to define it away so
-+  *       something that a standard won't usurp.
-+  * From http://tutimura.ath.cx/ptetex/?%C6%B0%BA%EE%CA%F3%B9%F0%2F134 */
-+ #ifdef getline
-+ #undef getline
-+ #endif
-+ #define getline web2c_getline
-+ 
-  
-  /* Declarations for the routines we provide ourselves in lib/.  */
-  
diff --git a/pkgs/tools/typesetting/tex/tetex/setup-hook.sh b/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
deleted file mode 100644
index 9c5424e881e3..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-addTeXMFPath () {
-    if test -d "$1/share/texmf-nix"; then
-        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
-    fi
-}
-
-envHooks+=(addTeXMFPath)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e6a3f16f569..77b4e51e4c44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17245,8 +17245,6 @@ in
 
   terraform = callPackage ../applications/networking/cluster/terraform {};
 
-  tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
-
   tewi-font = callPackage ../data/fonts/tewi  {};
 
   tex4ht = callPackage ../tools/typesetting/tex/tex4ht { };
