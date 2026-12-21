From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell.compiler.ghc902Bootstrap: init at 9.0.2
Date: Mon, 21 Dec 2026 10:59:57 +0000
Message-ID: <605438.patch.e63964a55c92@nixpkgs.nixlore.dev>
In-Reply-To: <605438@nixpkgs.nixlore.dev>
References: <605438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605438/commits/e63964a55c925756619b6afb40e5d4fa47699c92
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/6.10.4/build.mk   | 19 ++++
 .../ghc/bootstrap/6.10.4/default.nix          | 29 ++++++
 .../6.10.4/fptools-make-errors.patch          | 57 ++++++++++++
 .../ghc/bootstrap/6.10.4/libffi-ar.patch      | 15 +++
 .../compilers/ghc/bootstrap/6.12.3/build.mk   | 25 +++++
 .../ghc/bootstrap/6.12.3/default.nix          | 25 +++++
 .../6.12.3/rts-gnuc-visibility.patch          | 16 ++++
 .../compilers/ghc/bootstrap/6.6/default.nix   | 29 ++++++
 .../bootstrap/6.6/fptools-make-errors.patch   | 55 +++++++++++
 .../compilers/ghc/bootstrap/7.4.2/build.mk    | 23 +++++
 .../compilers/ghc/bootstrap/7.4.2/default.nix | 29 ++++++
 .../compilers/ghc/bootstrap/7.8.4/build.mk    | 27 ++++++
 .../compilers/ghc/bootstrap/7.8.4/default.nix | 24 +++++
 .../compilers/ghc/bootstrap/8.0.2/build.mk    | 27 ++++++
 .../compilers/ghc/bootstrap/8.0.2/default.nix | 27 ++++++
 .../compilers/ghc/bootstrap/8.4.4/build.mk    | 28 ++++++
 .../compilers/ghc/bootstrap/8.4.4/default.nix | 25 +++++
 .../compilers/ghc/bootstrap/8.8.4/build.mk    | 30 ++++++
 .../compilers/ghc/bootstrap/8.8.4/default.nix | 25 +++++
 .../compilers/ghc/bootstrap/9.0.2/build.mk    | 28 ++++++
 .../compilers/ghc/bootstrap/9.0.2/default.nix | 42 +++++++++
 .../compilers/ghc/bootstrap/default.nix       | 16 +++-
 .../compilers/ghc/bootstrap/make.nix          | 93 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           | 17 +++-
 24 files changed, 726 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.6/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/make.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk
new file mode 100644
index 000000000000..ccf0a425effd
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/build.mk
@@ -0,0 +1,19 @@
+# An unregisterised compiler via C, without GHCi, the native code generator,
+# profiling or documentation
+GhcUnregisterised = YES
+GhcWithNativeCodeGen = NO
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays =
+GhcRTSWays =
+SplitObjs = NO
+HADDOCK_DOCS = NO
+BUILD_DOCBOOK_HTML = NO
+BUILD_DOCBOOK_PS = NO
+BUILD_DOCBOOK_PDF = NO
+XMLDocWays =
+
+# C flags for 2009 C, and -fwrapv for the generated C
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HC_OPTS += -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix
new file mode 100644
index 000000000000..e527f6b81fd1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/default.nix
@@ -0,0 +1,29 @@
+# GHC 6.10.4 built by GHC 6.6: unregisterised via C, without GHCi, the native
+# code generator or profiling (build.mk).  6.10.4 is the newest release whose
+# configure accepts GHC 6.6 as the bootstrapping compiler.  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc66,
+}:
+
+mkGhc {
+  version = "6.10.4";
+  hash = "sha256-1mqOUlcvT/gZ/lxONMbdHoSndj4lw/rcwiJFPAvYU00=";
+  boot = ghc66;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  patches = [
+    ./fptools-make-errors.patch
+    ./libffi-ar.patch
+  ];
+
+  # ncurses for the terminfo library
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch b/pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch
new file mode 100644
index 000000000000..243eb3e073c1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/fptools-make-errors.patch
@@ -0,0 +1,57 @@
+fptools' make loops look for -i or -k in $(MFLAGS) to decide whether to stop
+at a failing subdirectory.  mk/boilerplate.mk adds --no-builtin-rules, so under
+GNU make 4 a sub-make's MFLAGS is "-r --no-print-directory", which the pattern
+*-r*[ik]* matches, and the loops carry on past every failure.  The
+single-letter flags are the first word of MAKEFLAGS.
+
+--- a/Makefile
++++ b/Makefile
+@@ -120,7 +120,7 @@
+ 	$(MAKE) -C libffi    all
+ 	$(MAKE) -C utils/mkdependC boot
+ 	$(MAKE) -C utils with-bootstrapping-compiler
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS_BUILD); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) boot $(MFLAGS);"; \
+@@ -211,7 +211,7 @@
+ install :: check-packages
+ 	$(MKDIRHIER) $(DESTDIR)$(datadir)
+ 	echo "[]" > $(DESTDIR)$(datadir)/package.conf
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+@@ -258,7 +258,7 @@
+ 	$(INSTALL_DATA) $(INSTALL_OPTS) extra-gcc-opts $(DESTDIR)$(libdir)
+ 
+ install-docs ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+--- a/mk/recurse.mk
++++ b/mk/recurse.mk
+@@ -67,7 +67,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	if [ $$x_on_err -eq 0 ]; \
+ 	    then echo "Won't exit on error due to MFLAGS: ${MFLAGS}"; \
+ 	fi; \
+--- a/mk/target.mk
++++ b/mk/target.mk
+@@ -667,7 +667,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(WAYS) ; do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) way=$$i $@;"; \
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch b/pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch
new file mode 100644
index 000000000000..faf47cc0e0c5
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.10.4/libffi-ar.patch
@@ -0,0 +1,15 @@
+mk/config.mk sets AR to "ar q".  stdenv already exports AR, so make exports
+its own value to the commands it runs, and libffi's libtool then runs
+"ar q cru".  libffi's configure gets a plain ar.
+
+--- a/libffi/Makefile
++++ b/libffi/Makefile
+@@ -84,7 +84,7 @@
+ 	    PATH=`pwd`:$$PATH; \
+ 	    export PATH; \
+ 	    cd build && \
+-	    CC=$(WhatGccIsCalled) $(SHELL) configure \
++	    CC=$(WhatGccIsCalled) AR=ar RANLIB=ranlib $(SHELL) configure \
+ 		  --enable-static=yes \
+ 	          --enable-shared=$(EnableShared) \
+ 		  --host=$(PLATFORM) --build=$(PLATFORM)
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk b/pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk
new file mode 100644
index 000000000000..1f5a758bf72f
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.12.3/build.mk
@@ -0,0 +1,25 @@
+# A registerised compiler with the native code generator, without GHCi,
+# profiling or documentation.  Stage 1 is compiled by the unregisterised boot
+# compiler via C, and everything stage 1 compiles is native code.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays =
+SplitObjs = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_DOCBOOK_HTML = NO
+BUILD_DOCBOOK_PS = NO
+BUILD_DOCBOOK_PDF = NO
+LATEX_DOCS = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for 2010 C, and -fwrapv for the C the unregisterised boot compiler
+# generates
+SRC_HC_OPTS = -H64m -O -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix
new file mode 100644
index 000000000000..f08ffd15d724
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.12.3/default.nix
@@ -0,0 +1,25 @@
+# GHC 6.12.3 built by GHC 6.10.4, the first release of the ghc.mk build
+# system and the first registerised GHC of the chain: the native code
+# generator, without GHCi or profiling (build.mk).  The tarball's generated
+# parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc6104,
+}:
+
+mkGhc {
+  version = "6.12.3";
+  hash = "sha256-bL2+QVAR8sfRXk2FB1jY05P3Bhe4jLMjfSxgK7YOXmg=";
+  boot = ghc6104;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  patches = [ ./rts-gnuc-visibility.patch ];
+
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch b/pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch
new file mode 100644
index 000000000000..5d60f2440c46
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.12.3/rts-gnuc-visibility.patch
@@ -0,0 +1,16 @@
+Rts.h defines BEGIN_RTS_PRIVATE and END_RTS_PRIVATE as "#pragma GCC
+visibility" lines for gcc 5 and later, which did not exist in 2010.  A
+directive cannot come from a macro expansion, so every use fails to compile.
+Take the branch every gcc of the time took.
+
+--- a/includes/Rts.h
++++ b/includes/Rts.h
+@@ -57,7 +57,7 @@
+ #define RTS_PRIVATE  /* disabled: RTS_PRIVATE */
+ #endif
+ 
+-#if __GNUC__ > 4
++#if 0
+ #define BEGIN_RTS_PRIVATE #pragma GCC visibility push(hidden)
+ #define END_RTS_PRIVATE   #pragma GCC visibility pop
+ #else
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.6/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.6/default.nix
new file mode 100644
index 000000000000..192d00e50f61
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.6/default.nix
@@ -0,0 +1,29 @@
+# GHC 6.6 built by GHC 6.2.2: unregisterised via C, without GHCi, the native
+# code generator or profiling.
+#
+# The chain's patch lets configure accept a current Perl, passes -threaded
+# only with GHCi, gives the rts package's C options -std=gnu89 -fwrapv, and
+# adds a mk/build.mk with the configuration and the C flags a 2006 tree needs
+# from a current gcc.  The tarball's generated parsers and lexers are newer
+# than their grammars and are used as shipped, as for GHC 6.2.2, so neither
+# happy nor alex is needed.
+{
+  mkGhc,
+  ghc-bootstrap-src,
+  gmp,
+  ghc622,
+}:
+
+mkGhc {
+  version = "6.6";
+  hash = "sha256-ebKikTbVbIEgpSYYgpdgMwTcgNMJPNp2/ek5331NzH4=";
+  boot = ghc622;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  patches = [
+    "${ghc-bootstrap-src}/ghc66/ghc-6.6-by-622.patch"
+    ./fptools-make-errors.patch
+  ];
+
+  buildInputs = [ gmp ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch b/pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch
new file mode 100644
index 000000000000..447e7cf52fcf
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.6/fptools-make-errors.patch
@@ -0,0 +1,55 @@
+fptools' make loops look for -i or -k in $(MFLAGS) to decide whether to stop
+at a failing subdirectory.  mk/boilerplate.mk adds --no-builtin-rules, so under
+GNU make 4 a sub-make's MFLAGS is "-r --no-print-directory", which the pattern
+*-r*[ik]* matches, and the loops carry on past every failure.  The
+single-letter flags are the first word of MAKEFLAGS.
+
+--- a/Makefile
++++ b/Makefile
+@@ -79,7 +79,7 @@
+ 
+ stage1 : check-packages
+ 	$(MAKE) -C utils/mkdependC boot
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS_NOLIB); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) boot $(MFLAGS);"; \
+@@ -130,7 +130,7 @@
+ 
+ # Same as default rule, but we pass $(INSTALL_STAGE) to $(MAKE) too
+ install :: check-packages
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+@@ -172,7 +172,7 @@
+ endif
+ 
+ install-docs ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
+--- a/mk/target.mk
++++ b/mk/target.mk
+@@ -1081,7 +1081,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(WAYS) ; do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) way=$$i $@;"; \
+@@ -1175,7 +1175,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "== $(MAKE) $@ $(MFLAGS);"; \
diff --git a/pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk
new file mode 100644
index 000000000000..318d7ce352e1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.4.2/build.mk
@@ -0,0 +1,23 @@
+# A registerised compiler with the native code generator, without GHCi,
+# profiling or documentation
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays =
+SplitObjs = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_DOCBOOK_HTML = NO
+BUILD_DOCBOOK_PS = NO
+BUILD_DOCBOOK_PDF = NO
+LATEX_DOCS = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for 2012 C, and -fwrapv for any C the compilers generate
+SRC_HC_OPTS = -H64m -O -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix
new file mode 100644
index 000000000000..fc894058cf95
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.4.2/default.nix
@@ -0,0 +1,29 @@
+# GHC 7.4.2 built by GHC 6.12.3: registerised with the native code generator,
+# without GHCi or profiling (build.mk).  7.4.2 asks for a 6.12 or later as the
+# bootstrapping compiler, so 7.0 and 7.2 are skipped.  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc6123,
+}:
+
+mkGhc {
+  version = "7.4.2";
+  hash = "sha256-8u4SiaM8xwU5KHEphBrMfq8WESu2DFm1pu6RiHv9g20=";
+  boot = ghc6123;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  # The tarball comes with utils/ghc-pwd/dist-boot, a ghc-pwd binary built by
+  # the release's own GHC.  configure rebuilds it anyway.
+  postUnpack = ''
+    rm -r "$sourceRoot/utils/ghc-pwd/dist-boot"
+  '';
+
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk
new file mode 100644
index 000000000000..1342e79b1794
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.8.4/build.mk
@@ -0,0 +1,27 @@
+# A registerised compiler with the native code generator, without GHCi,
+# profiling or documentation
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays =
+# Static only, as the GHCs before 7.8
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
+SplitObjs = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_DOCBOOK_HTML = NO
+BUILD_DOCBOOK_PS = NO
+BUILD_DOCBOOK_PDF = NO
+LATEX_DOCS = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for 2014 C, and -fwrapv for any C the compilers generate
+SRC_HC_OPTS = -H64m -O -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix
new file mode 100644
index 000000000000..f22b1bce4054
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/7.8.4/default.nix
@@ -0,0 +1,24 @@
+# GHC 7.8.4 built by GHC 7.4.2: registerised with the native code generator,
+# statically linked, without GHCi or profiling (build.mk).  The last GHC of
+# the chain on GMP 6.1.2.  The tarball's generated parsers and lexers are used
+# as shipped.
+{
+  mkGhc,
+  ncurses,
+  gmp,
+  ghc742,
+}:
+
+mkGhc {
+  version = "7.8.4";
+  hash = "sha256-wxnNlK2yhBd+0ObSFUbtC5AK2EuGuHwGqZ6sNRUpgsQ=";
+  srcExtension = "xz";
+  boot = ghc742;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu89 -fpermissive -w";
+
+  buildInputs = [
+    gmp
+    ncurses
+  ];
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk
new file mode 100644
index 000000000000..734d317a40d1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.0.2/build.mk
@@ -0,0 +1,27 @@
+# A registerised compiler with the native code generator, statically linked,
+# without GHCi, profiling or documentation.  The threaded runtime system is
+# built for iserv, which links against it.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays = thr
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
+BUILD_PROF_LIBS = NO
+SplitObjs = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_SPHINX_HTML = NO
+BUILD_SPHINX_PDF = NO
+BUILD_MAN = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for C99, which integer-gmp needs
+SRC_HC_OPTS = -H64m -O -optc-std=gnu11 -optc-w
+SRC_CC_OPTS += -std=gnu11 -w
+SRC_HSC2HS_OPTS += --cflag=-std=gnu11 --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix
new file mode 100644
index 000000000000..9dde36f75364
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.0.2/default.nix
@@ -0,0 +1,27 @@
+# GHC 8.0.2 built by GHC 7.8.4: registerised with the native code generator,
+# statically linked, without GHCi or profiling (build.mk).  The first GHC of
+# the chain on the current GMP: from 8.0, integer-gmp works on limbs and does
+# not meet GMP 6.2's lazy mpz_init.  The tarball's generated parsers and
+# lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc784,
+}:
+
+mkGhc {
+  version = "8.0.2";
+  hash = "sha256-EWJUU+HQaGs/pnOZiPcOysg2ytwwufDItJ75CR1hGLE=";
+  srcExtension = "xz";
+  boot = ghc784;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu11 -w";
+
+  buildInputs = [
+    currentGmp
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk
new file mode 100644
index 000000000000..b3aa703acf15
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.4.4/build.mk
@@ -0,0 +1,28 @@
+# A registerised compiler with the native code generator, statically linked,
+# without GHCi, profiling or documentation.  The threaded runtime system is
+# built for iserv, which links against it.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = NO
+GhcWithSMP = NO
+GhcLibWays = v
+GhcRTSWays = thr
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
+BUILD_PROF_LIBS = NO
+SplitObjs = NO
+SplitSections = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_SPHINX_HTML = NO
+BUILD_SPHINX_PDF = NO
+BUILD_MAN = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for C99, which integer-gmp needs
+SRC_HC_OPTS = -H64m -O -optc-std=gnu11 -optc-w
+SRC_CC_OPTS += -std=gnu11 -w
+SRC_HSC2HS_OPTS += --cflag=-std=gnu11 --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix
new file mode 100644
index 000000000000..313902031602
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.4.4/default.nix
@@ -0,0 +1,25 @@
+# GHC 8.4.4 built by GHC 8.0.2: registerised with the native code generator,
+# statically linked, without GHCi or profiling (build.mk).  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc802,
+}:
+
+mkGhc {
+  version = "8.4.4";
+  hash = "sha256-ERF3NaWOUHxIHAnz85rloxTp+/SfwxCVKPmep5WQBLI=";
+  srcExtension = "xz";
+  boot = ghc802;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu11 -w";
+
+  buildInputs = [
+    currentGmp
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk b/pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk
new file mode 100644
index 000000000000..3fe29a8502e7
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.8.4/build.mk
@@ -0,0 +1,30 @@
+# A registerised compiler with the native code generator, GHCi and the
+# threaded runtime system, statically linked, without profiling or
+# documentation.  8.8.4's DynFlags.hs does not compile without GHCi, and the
+# Hadrian of later releases runs with -qg, which a runtime system without SMP
+# rejects.
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = YES
+GhcWithSMP = YES
+GhcLibWays = v
+GhcRTSWays = thr
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
+BUILD_PROF_LIBS = NO
+SplitObjs = NO
+SplitSections = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_SPHINX_HTML = NO
+BUILD_SPHINX_PDF = NO
+BUILD_MAN = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for C99, which integer-gmp needs
+SRC_HC_OPTS = -H64m -O -optc-std=gnu11 -optc-w
+SRC_CC_OPTS += -std=gnu11 -w
+SRC_HSC2HS_OPTS += --cflag=-std=gnu11 --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix b/pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix
new file mode 100644
index 000000000000..42f95ef3ddad
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/8.8.4/default.nix
@@ -0,0 +1,25 @@
+# GHC 8.8.4 built by GHC 8.4.4: registerised with the native code generator,
+# GHCi and the threaded runtime system, statically linked, without profiling
+# (build.mk).  The tarball's generated parsers and lexers are used as shipped.
+{
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc844,
+}:
+
+mkGhc {
+  version = "8.8.4";
+  hash = "sha256-8FBeOLIjX/nxCQtR9E1sjv03EGjlprtCoqbYtntf/C0=";
+  srcExtension = "xz";
+  boot = ghc844;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu11 -w";
+
+  buildInputs = [
+    currentGmp
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk
new file mode 100644
index 000000000000..5dd8391e217b
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/9.0.2/build.mk
@@ -0,0 +1,28 @@
+# A registerised compiler with the native code generator, GHCi and the
+# threaded runtime system, statically linked, without profiling or
+# documentation
+GhcUnregisterised = NO
+GhcWithNativeCodeGen = YES
+GhcWithInterpreter = YES
+GhcWithSMP = YES
+GhcLibWays = v
+GhcRTSWays = thr
+DYNAMIC_BY_DEFAULT = NO
+DYNAMIC_GHC_PROGRAMS = NO
+DYNAMIC_TOO = NO
+BUILD_PROF_LIBS = NO
+SplitObjs = NO
+SplitSections = NO
+HADDOCK_DOCS = NO
+HSCOLOUR_SRCS = NO
+BUILD_SPHINX_HTML = NO
+BUILD_SPHINX_PDF = NO
+BUILD_MAN = NO
+GhcStage1HcOpts = -O
+GhcStage2HcOpts = -O -fasm
+GhcLibHcOpts = -O -fasm
+
+# C flags for C99, which integer-gmp needs
+SRC_HC_OPTS = -H64m -O -optc-std=gnu11 -optc-w
+SRC_CC_OPTS += -std=gnu11 -w
+SRC_HSC2HS_OPTS += --cflag=-std=gnu11 --cflag=-w
diff --git a/pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix
new file mode 100644
index 000000000000..e461e2b93307
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/9.0.2/default.nix
@@ -0,0 +1,42 @@
+# GHC 9.0.2 built by GHC 8.8.4, the last release with the make build system:
+# registerised with the native code generator, GHCi and the threaded runtime
+# system, statically linked, without profiling (build.mk).  The tarball's
+# generated parsers and lexers are used as shipped.
+{
+  lib,
+  mkGhc,
+  ncurses,
+  currentGmp,
+  ghc884,
+}:
+
+mkGhc {
+  version = "9.0.2";
+  hash = "sha256-FA5CuWNGMi0aOesXYCvNx24pICitSmkoayMLqxiKkZc=";
+  srcExtension = "xz";
+  boot = ghc884;
+  buildMk = ./build.mk;
+  configureCFlags = "-std=gnu11 -w";
+
+  # The tarball comes with a build of containers by the release's own GHC
+  # (libraries/containers/containers/dist-install) and an object file in
+  # utils/hsc2hs.  Nothing uses them.
+  postUnpack = ''
+    rm -r "$sourceRoot/libraries/containers/containers/dist-install"
+    rm "$sourceRoot/utils/hsc2hs/test.o"
+  '';
+
+  # ghc-bignum records GMP's directories only when configure is given them,
+  # and programs the installed compiler links need them outside this build
+  configureFlags = [
+    "--with-gmp-includes=${lib.getDev currentGmp}/include"
+    "--with-gmp-libraries=${lib.getLib currentGmp}/lib"
+  ];
+
+  buildInputs = [
+    currentGmp
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 13e5048a866a..c48089511cd0 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -1,7 +1,8 @@
 # GHC built from source, with no Haskell binary to start from.  Hugs (C) runs
 # MicroHs, MicroHs compiles GHC 6.2.2's compiler proper, and that compiler
 # then builds GHC 6.2.2's runtime and libraries and compiles itself until its
-# output reaches a fixed point.
+# output reaches a fixed point.  Each later GHC is built by the one before it
+# with its own build system.
 #
 # The chain, its patches and the reasons for each step come from
 # https://github.com/andreabedini/ghc-bootstrap.  The derivations here follow
@@ -12,6 +13,7 @@
   newScope,
   fetchFromGitHub,
   microhs,
+  gmp,
 }:
 
 lib.makeScope newScope (self: {
@@ -38,5 +40,17 @@ lib.makeScope newScope (self: {
 
   happy = self.callPackage ./happy.nix { };
   gmp = self.callPackage ./gmp.nix { };
+  # The current GMP, for GHC 8.0.2 and later
+  currentGmp = gmp;
   ghc622 = self.callPackage ./6.2.2 { };
+  mkGhc = self.callPackage ./make.nix { };
+  ghc66 = self.callPackage ./6.6 { };
+  ghc6104 = self.callPackage ./6.10.4 { };
+  ghc6123 = self.callPackage ./6.12.3 { };
+  ghc742 = self.callPackage ./7.4.2 { };
+  ghc784 = self.callPackage ./7.8.4 { };
+  ghc802 = self.callPackage ./8.0.2 { };
+  ghc844 = self.callPackage ./8.4.4 { };
+  ghc884 = self.callPackage ./8.8.4 { };
+  ghc902 = self.callPackage ./9.0.2 { };
 })
diff --git a/pkgs/development/compilers/ghc/bootstrap/make.nix b/pkgs/development/compilers/ghc/bootstrap/make.nix
new file mode 100644
index 000000000000..4001fec5b248
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/make.nix
@@ -0,0 +1,93 @@
+# The configure and make build of each GHC after 6.2.2 that still has one,
+# with the GHC before it as the bootstrapping compiler.  A link passes its
+# version, tarball hash, boot compiler, mk/build.mk and the C flags for
+# configure's test programs, and any other mkDerivation arguments it needs.
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  versionCheckHook,
+  chainMeta,
+}:
+
+{
+  version,
+  hash,
+  boot,
+  srcExtension ? "bz2",
+  buildMk ? null,
+  # configure's test programs are C of the release's time, which a current
+  # gcc rejects
+  configureCFlags,
+  configureFlags ? [ ],
+  ...
+}@args:
+
+stdenv.mkDerivation (
+  {
+    pname = "ghc";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://downloads.haskell.org/~ghc/${version}/ghc-${version}-src.tar.${srcExtension}";
+      inherit hash;
+    };
+
+    postPatch = ''
+      patchShebangs .
+    ''
+    + lib.optionalString (buildMk != null) ''
+      cp ${buildMk} mk/build.mk
+    '';
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      perl
+      boot
+    ];
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    # The boot compiler and the programs it links are non-PIE (6.2.2/boot.nix)
+    env = boot.nonPie;
+
+    # From 8.4, configure takes the C compiler as CC, and from 8.8 the boot
+    # compiler as GHC.  The installed compiler runs gcc by the path given.
+    configureFlags = [
+      ((if lib.versionOlder version "8.8" then "--with-ghc=" else "GHC=") + lib.getExe boot)
+      ((if lib.versionOlder version "8.4" then "--with-gcc=" else "CC=") + lib.getExe stdenv.cc)
+      "CFLAGS=${configureCFlags}"
+    ]
+    ++ configureFlags;
+
+    doInstallCheck = true;
+
+    versionCheckProgramArg = "--numeric-version";
+
+    passthru = {
+      inherit (boot) nonPie;
+      inherit boot;
+      # What Nixpkgs' Haskell package sets ask of a compiler
+      targetPrefix = "";
+      haskellCompilerName = "ghc-${version}";
+      enableShared = false;
+    };
+
+    meta = chainMeta // {
+      description = "Glasgow Haskell Compiler ${version}, bootstrapped from source through GHC 6.2.2";
+      license = lib.licenses.bsd3;
+      mainProgram = "ghc";
+    };
+  }
+  // removeAttrs args [
+    "version"
+    "hash"
+    "boot"
+    "srcExtension"
+    "buildMk"
+    "configureCFlags"
+    "configureFlags"
+  ]
+)
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6ca5ffff898e..4350fb8d3598 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -17,6 +17,7 @@ let
     "ghc966DebianBinary"
     "ghc984Binary"
     "ghc622Bootstrap" # GHCs bootstrapped from source
+    "ghc902Bootstrap"
   ];
 
   haskellLibUncomposable = import ../development/haskell-modules/lib {
@@ -93,6 +94,10 @@ in
   compiler = pkgs.lib.recurseIntoAttrs (
     let
       bb = pkgsBuildBuild.haskell;
+      # The chain of GHCs built from source through Hugs and MicroHs
+      ghcBootstrap = callPackage ../development/compilers/ghc/bootstrap {
+        inherit (bb.compiler) microhs;
+      };
     in
     {
       # Required to bootstrap 9.4.8.
@@ -105,10 +110,8 @@ in
       ghc984Binary = callPackage ../development/compilers/ghc/9.8.4-binary.nix { };
 
       # Built from source through Hugs and MicroHs, without a GHC binary
-      ghc622Bootstrap =
-        (callPackage ../development/compilers/ghc/bootstrap {
-          inherit (bb.compiler) microhs;
-        }).ghc622;
+      ghc622Bootstrap = ghcBootstrap.ghc622;
+      ghc902Bootstrap = ghcBootstrap.ghc902;
 
       ghc948 = callPackage ../development/compilers/ghc/9.4.8.nix {
         bootPkgs =
@@ -277,6 +280,12 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
         packageSetConfig = bootstrapPackageSet;
       };
+      ghc902Bootstrap = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.ghc902Bootstrap;
+        ghc = bh.compiler.ghc902Bootstrap;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
+        packageSetConfig = bootstrapPackageSet;
+      };
       ghc966DebianBinary = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc966DebianBinary;
         ghc = bh.compiler.ghc966DebianBinary;
