From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: 11.0.7 -> 11.2.5
Date: Tue, 05 Jul 2016 15:44:21 +0000
Message-ID: <16731.patch.d005781409eb@nixpkgs.nixlore.dev>
In-Reply-To: <16731@nixpkgs.nixlore.dev>
References: <16731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16731/commits/d005781409eb66bfaa38548eb7b73f81fbd8852d
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysstat/default.nix   |  8 ++++---
 pkgs/os-specific/linux/sysstat/install.patch | 25 ++++++++++----------
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index 16431c465c16..28d211a659ac 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchurl, gettext, bzip2 }:
 
 stdenv.mkDerivation rec {
-  name = "sysstat-11.0.7";
+  name = "sysstat-${version}";
+  version = "11.2.5";
 
   src = fetchurl {
     url = "http://perso.orange.fr/sebastien.godard/${name}.tar.xz";
-    sha256 = "12j55rdx1hyhsc5qm0anx9h9siaa58lhh9dchp40q4ag2wxamp1r";
+    sha256 = "4d5c9cd9122aa933ac477f369eb40c66236365a88516577c9655516f6f32e8e4";
   };
 
   buildInputs = [ gettext ];
@@ -17,7 +18,8 @@ stdenv.mkDerivation rec {
     export SYSTEMCTL=systemctl
   '';
 
-  makeFlags = "SYSCONFIG_DIR=$(out)/etc IGNORE_MAN_GROUP=y CHOWN=true";
+  configureFlags = "--disable-file-attr";
+  makeFlags = "SYSCONFIG_DIR=$(out)/etc CHOWN=true";
   installTargets = "install_base install_nls install_man";
 
   patches = [ ./install.patch ];
diff --git a/pkgs/os-specific/linux/sysstat/install.patch b/pkgs/os-specific/linux/sysstat/install.patch
index 473fa30b98b4..de425e3f6aaa 100644
--- a/pkgs/os-specific/linux/sysstat/install.patch
+++ b/pkgs/os-specific/linux/sysstat/install.patch
@@ -1,13 +1,12 @@
-diff -rc sysstat-11.0.1/Makefile.in sysstat-11.0.1-new/Makefile.in
-*** sysstat-11.0.1/Makefile.in	2014-08-30 15:38:39.000000000 +0200
---- sysstat-11.0.1-new/Makefile.in	2014-12-18 14:40:45.466349009 +0100
-***************
-*** 331,337 ****
-  install_base: all sa1 sa2 sysstat.sysconfig install_man install_nls \
-  	contrib/isag/isag
-  	mkdir -p $(DESTDIR)$(SA_LIB_DIR)
-- 	mkdir -p $(DESTDIR)$(SA_DIR)
-  ifeq ($(CLEAN_SA_DIR),y)
-  	find $(DESTDIR)$(SA_DIR) \( -name 'sar??' -o -name 'sa??' -o -name 'sar??.gz' -o -name 'sa??.gz' \) \
-  		-exec rm -f {} \;
---- 331,336 ----
+diff --git a/Makefile.in b/Makefile-new.in
+index a92f4f5..5d60f1e 100644
+--- a/Makefile.in
++++ b/Makefile-new.in
+@@ -349,7 +349,6 @@ endif
+ install_base: all sa1 sa2 sysstat.sysconfig install_man install_nls \
+ 	contrib/isag/isag
+ 	mkdir -p $(DESTDIR)$(SA_LIB_DIR)
+-	mkdir -p $(DESTDIR)$(SA_DIR)
+ ifeq ($(CLEAN_SA_DIR),y)
+ 	find $(DESTDIR)$(SA_DIR) \( -name 'sar??' -o -name 'sa??' -o -name 'sar??.gz' -o -name 'sa??.gz' \) \
+ 		-exec rm -f {} \;
