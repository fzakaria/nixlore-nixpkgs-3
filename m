From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hare: 0.26.0.1 -> 0.26.3
Date: Thu, 24 Dec 2026 10:37:33 +0000
Message-ID: <606847.patch.91e673427d51@nixpkgs.nixlore.dev>
In-Reply-To: <606847@nixpkgs.nixlore.dev>
References: <606847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606847/commits/91e673427d51df10c35b7ee3a573271544dcd878
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hare/002-dont-build-haredoc.patch      | 54 +++++++++++--------
 pkgs/by-name/ha/hare/package.nix              |  4 +-
 2 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch b/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
index 2c5428f0679b..5b44fb9cc413 100644
--- a/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
+++ b/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
@@ -1,34 +1,37 @@
-diff --git i/Makefile w/Makefile
-index d1f50f5e..d60e93f6 100644
---- i/Makefile
-+++ w/Makefile
-@@ -5,7 +5,7 @@ all:
- include config.mk
- include makefiles/$(PLATFORM).$(ARCH).mk
- 
--all: $(BINOUT)/hare-configured $(BINOUT)/haredoc docs
-+all: $(BINOUT)/hare-configured docs
- 
- HARE_DEFINES = \
- 	-D PLATFORM:str='"$(PLATFORM)"' \
-@@ -82,14 +82,12 @@ docs: \
+From 68b47129a11be06c688d168b9821b7eaf711e90f Mon Sep 17 00:00:00 2001
+From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
+Date: Thu, 24 Dec 2026 10:29:22 +0100
+Subject: [PATCH] foooo
+
+---
+ Makefile | 10 +++-------
+ 1 file changed, 3 insertions(+), 7 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 9f8ef704..3eba38cc 100644
+--- a/Makefile
++++ b/Makefile
+@@ -81,17 +81,15 @@ docs: \
+ 	docs/hare-build.1 \
  	docs/hare-cache.1 \
  	docs/hare-deps.1 \
- 	docs/hare-tool.1 \
 -	docs/haredoc.1 \
  	docs/hare-run.1 \
  	docs/hare-test.1 \
+ 	docs/hare-tool.1 \
+ 	docs/hare-version.1 \
 -	docs/haredoc.5 \
- 	docs/hare-module.5
+ 	docs/hare-module.5 \
+ 	docs/hare.ini.5
  
--MAN1 = hare hare-build hare-cache hare-deps haredoc hare-run hare-test hare-tool
--MAN5 = haredoc hare-module
-+MAN1 = hare hare-build hare-cache hare-deps hare-run hare-test hare-tool
-+MAN5 = hare-module
+-MAN1 = hare hare-build hare-cache hare-deps haredoc hare-run hare-test hare-tool hare-version
+-MAN5 = haredoc hare-module hare.ini
++MAN1 = hare hare-build hare-cache hare-deps hare-run hare-test hare-tool hare-version
++MAN5 = hare-module hare.ini
  
  bootstrap:
  	@BINOUT=$(BINOUT) ./scripts/genbootstrap
-@@ -110,7 +108,6 @@ install-cmd: all $(BINOUT)/hare-configured
+@@ -112,7 +110,6 @@ install-cmd: all $(BINOUT)/hare-configured
  		'$(DESTDIR)$(BINDIR)' '$(DESTDIR)$(MANDIR)/man1' \
  		'$(DESTDIR)$(BINDIR)' '$(DESTDIR)$(MANDIR)/man5'
  	install -m755 '$(BINOUT)/hare-configured' '$(DESTDIR)$(BINDIR)/hare'
@@ -36,7 +39,7 @@ index d1f50f5e..d60e93f6 100644
  	for i in $(MAN1); do install -m644 docs/$$i.1 '$(DESTDIR)$(MANDIR)'/man1/$$i.1; done
  	for i in $(MAN5); do install -m644 docs/$$i.5 '$(DESTDIR)$(MANDIR)'/man5/$$i.5; done
  
-@@ -121,7 +118,6 @@ install-mods:
+@@ -123,10 +120,9 @@ install-mods:
  
  uninstall:
  	rm -- '$(DESTDIR)$(BINDIR)/hare'
@@ -44,3 +47,10 @@ index d1f50f5e..d60e93f6 100644
  	for i in $(MAN1); do rm -- '$(DESTDIR)$(MANDIR)'/man1/$$i.1; done
  	for i in $(MAN5); do rm -- '$(DESTDIR)$(MANDIR)'/man5/$$i.5; done
  	rm -r -- '$(DESTDIR)$(STDLIB)'
+ 
+-.PHONY: all $(BINOUT)/hare-configured $(BINOUT)/haredoc bootstrap clean check \
++.PHONY: all $(BINOUT)/hare-configured bootstrap clean check \
+ 	docs docs/html install start uninstall
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index a6220e54711f..b613cd1b3cbd 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -80,7 +80,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare";
-  version = "0.26.0.1";
+  version = "0.26.3";
 
   outputs = [
     "out"
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~sircmpwn";
     repo = "hare";
     tag = finalAttrs.version;
-    hash = "sha256-ypu3GXO2hTGg26l0+FUzEMK/+HiylJIWQxe9UbhKXz4=";
+    hash = "sha256-Me5LIUheduqnGyWplneMygnBPt31vIKyaJtGweIOD+w=";
   };
 
   patches = [
