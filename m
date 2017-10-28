From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] openldap: Enable cross-compiling
Date: Sat, 28 Oct 2017 00:07:11 +0000
Message-ID: <30882.patch.16526423fc37@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/16526423fc37e8819bd899d8095db29f96fc759f
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openldap/default.nix            | 13 +++++++--
 .../libraries/openldap/fix-link-order.patch   | 29 +++++++++++++++++++
 .../libraries/openldap/no-strip.patch         | 12 ++++++++
 3 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/openldap/fix-link-order.patch
 create mode 100644 pkgs/development/libraries/openldap/no-strip.patch

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 56118c9bbb2c..aba82acf2d8b 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
       url = "https://bz-attachments.freebsd.org/attachment.cgi?id=183223";
       sha256 = "1fiy457hrxmydybjlvn8ypzlavz22cz31q2rga07n32dh4x759r3";
     })
+
+    ./no-strip.patch
   ];
   patchFlags = [ "-p0" ];
 
@@ -21,7 +23,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ openssl cyrus_sasl db groff libtool ];
+  nativeBuildInputs = [ groff ];
+  buildInputs = [ openssl cyrus_sasl db libtool ];
 
   configureFlags =
     [ "--enable-overlays"
@@ -32,7 +35,13 @@ stdenv.mkDerivation rec {
       "--enable-crypt"
     ] ++ stdenv.lib.optional (openssl == null) "--without-tls"
       ++ stdenv.lib.optional (cyrus_sasl == null) "--without-cyrus-sasl"
-      ++ stdenv.lib.optional stdenv.isFreeBSD "--with-pic";
+      ++ stdenv.lib.optional stdenv.isFreeBSD "--with-pic"
+      ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
+         [ "--with-yielding-select=no"
+           # the autoconf check will otherwise conclude that memcmp is broken, leading to
+           # "undefined lutil_memcmp" errors at link time. See
+           # http://markmail.org/message/kksqgqafvilfu3at.
+           "ac_cv_func_memcmp_working=yes" ];
 
   installFlags = [ "sysconfdir=$(out)/etc" "localstatedir=$(out)/var" ];
 
diff --git a/pkgs/development/libraries/openldap/fix-link-order.patch b/pkgs/development/libraries/openldap/fix-link-order.patch
new file mode 100644
index 000000000000..07058a1e2de9
--- /dev/null
+++ b/pkgs/development/libraries/openldap/fix-link-order.patch
@@ -0,0 +1,29 @@
+diff build/top.mk build/top.mk
+--- build/top.mk
++++ build/top.mk
+@@ -170,10 +170,9 @@ LDAP_LIBREWRITE_A = $(LDAP_LIBDIR)/librewrite/librewrite.a
+ LDAP_LIBLUNICODE_A = $(LDAP_LIBDIR)/liblunicode/liblunicode.a
+ LDAP_LIBLUTIL_A = $(LDAP_LIBDIR)/liblutil/liblutil.a
+ 
+-LDAP_L = $(LDAP_LIBLUTIL_A) \
+-	$(LDAP_LIBLDAP_LA) $(LDAP_LIBLBER_LA)
++LDAP_L = $(LDAP_LIBLDAP_LA) $(LDAP_LIBLBER_LA) $(LDAP_LIBLUTIL_A)
+ SLAPD_L = $(LDAP_LIBLUNICODE_A) $(LDAP_LIBREWRITE_A) \
+-	$(LDAP_LIBLUTIL_A) $(LDAP_LIBLDAP_R_LA) $(LDAP_LIBLBER_LA)
++  $(LDAP_LIBLDAP_R_LA) $(LDAP_LIBLBER_LA) $(LDAP_LIBLUTIL_A)
+ 
+ WRAP_LIBS = @WRAP_LIBS@
+ # AutoConfig generated 
+diff --git a/libraries/librewrite/Makefile.in b/libraries/librewrite/Makefile.in
+--- libraries/librewrite/Makefile.in
++++ libraries/librewrite/Makefile.in
+@@ -28,8 +28,7 @@ LDAP_LIBDIR= ../../libraries
+ 
+ LIBRARY = librewrite.a
+ PROGRAMS	= rewrite
+-XLIBS = $(LIBRARY) $(LDAP_LIBLUTIL_A) \
+-	$(LDAP_LIBLDAP_R_LA) $(LDAP_LIBLBER_LA)
++XLIBS = $(LIBRARY) $(LDAP_LIBLDAP_R_LA) $(LDAP_LIBLUTIL_A) $(LDAP_LIBLBER_LA)
+ XXLIBS  = $(SECURITY_LIBS) $(LUTIL_LIBS)
+ XXXLIBS = $(LTHREAD_LIBS)
+ 
diff --git a/pkgs/development/libraries/openldap/no-strip.patch b/pkgs/development/libraries/openldap/no-strip.patch
new file mode 100644
index 000000000000..af994c68a6f5
--- /dev/null
+++ b/pkgs/development/libraries/openldap/no-strip.patch
@@ -0,0 +1,12 @@
+diff --git build/top.mk build/top.mk
+--- build/top.mk
++++ build/top.mk
+@@ -59,7 +59,7 @@ INSTALL_PROGRAM = $(INSTALL)
+ INSTALL_DATA = $(INSTALL) -m 644
+ INSTALL_SCRIPT = $(INSTALL)
+ 
+-STRIP = -s
++STRIP =
+ 
+ LINT = lint
+ 5LINT = 5lint
