From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nspr: patch out timestamp-based impurities
Date: Wed, 13 Mar 2019 00:17:18 +0000
Message-ID: <57552.patch.699e5d50d30c@nixpkgs.nixlore.dev>
In-Reply-To: <57552@nixpkgs.nixlore.dev>
References: <57552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57552/commits/699e5d50d30c1744698bd30c17782d72a0898355
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nspr/default.nix   |  4 ++
 .../libraries/nspr/source_date_epoch.patch    | 57 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/libraries/nspr/source_date_epoch.patch

diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
index 56804d546673..20a2b7629d43 100644
--- a/pkgs/development/libraries/nspr/default.nix
+++ b/pkgs/development/libraries/nspr/default.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation {
     substituteInPlace configure.in --replace '@executable_path/' "$out/lib/"
   '';
 
+  # Avoid timestamp-based impurity
+  # Patch proposed upstream on 2019-03-15 to dev-tech-nspr@lists.mozilla.org
+  patches = [ ./source_date_epoch.patch ];
+
   HOST_CC = "cc";
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   configureFlags = [
diff --git a/pkgs/development/libraries/nspr/source_date_epoch.patch b/pkgs/development/libraries/nspr/source_date_epoch.patch
new file mode 100644
index 000000000000..0591779001a0
--- /dev/null
+++ b/pkgs/development/libraries/nspr/source_date_epoch.patch
@@ -0,0 +1,57 @@
+diff --git a/nspr/lib/ds/Makefile.in b/nspr/lib/ds/Makefile.in
+--- a/nspr/lib/ds/Makefile.in
++++ b/nspr/lib/ds/Makefile.in
+@@ -101,8 +101,8 @@
+ TINC = $(OBJDIR)/_pl_bld.h
+ PROD = $(notdir $(SHARED_LIBRARY))
+ NOW = $(MOD_DEPTH)/config/$(OBJDIR)/now
+-SH_DATE = $(shell date "+%Y-%m-%d %T")
+-SH_NOW = $(shell $(NOW))
++SH_DATE = $(shell date $${SOURCE_DATE_EPOCH:+-d "@$$SOURCE_DATE_EPOCH"} "+%Y-%m-%d %T")
++SH_NOW = $(shell echo $${SOURCE_DATE_EPOCH:-$(shell $(NOW))})
+ 
+ ifeq ($(NS_USE_GCC)_$(OS_ARCH),_WINNT)
+ 	SUF = i64
+diff --git a/nspr/lib/libc/src/Makefile.in b/nspr/lib/libc/src/Makefile.in
+--- a/nspr/lib/libc/src/Makefile.in
++++ b/nspr/lib/libc/src/Makefile.in
+@@ -103,8 +103,8 @@
+ TINC = $(OBJDIR)/_pl_bld.h
+ PROD = $(notdir $(SHARED_LIBRARY))
+ NOW = $(MOD_DEPTH)/config/$(OBJDIR)/now
+-SH_DATE = $(shell date "+%Y-%m-%d %T")
+-SH_NOW = $(shell $(NOW))
++SH_DATE = $(shell date $${SOURCE_DATE_EPOCH:+-d "@$$SOURCE_DATE_EPOCH"} "+%Y-%m-%d %T")
++SH_NOW = $(shell echo $${SOURCE_DATE_EPOCH:-$(shell $(NOW))})
+ 
+ ifeq ($(NS_USE_GCC)_$(OS_ARCH),_WINNT)
+ 	SUF = i64
+diff --git a/nspr/lib/prstreams/Makefile.in b/nspr/lib/prstreams/Makefile.in
+--- a/nspr/lib/prstreams/Makefile.in
++++ b/nspr/lib/prstreams/Makefile.in
+@@ -105,8 +105,8 @@
+ TINC = $(OBJDIR)/_pl_bld.h
+ PROD = $(notdir $(SHARED_LIBRARY))
+ NOW = $(MOD_DEPTH)/config/$(OBJDIR)/now
+-SH_DATE = $(shell date "+%Y-%m-%d %T")
+-SH_NOW = $(shell $(NOW))
++SH_DATE = $(shell date $${SOURCE_DATE_EPOCH:+-d "@$$SOURCE_DATE_EPOCH"} "+%Y-%m-%d %T")
++SH_NOW = $(shell echo $${SOURCE_DATE_EPOCH:-$(shell $(NOW))})
+ 
+ ifeq ($(OS_ARCH), WINNT)
+ 	SUF = i64
+diff --git a/nspr/pr/src/Makefile.in b/nspr/pr/src/Makefile.in
+--- a/nspr/pr/src/Makefile.in
++++ b/nspr/pr/src/Makefile.in
+@@ -311,8 +311,8 @@
+ endif
+ 
+ NOW = $(MOD_DEPTH)/config/$(OBJDIR)/now
+-SH_DATE = $(shell date "+%Y-%m-%d %T")
+-SH_NOW = $(shell $(NOW))
++SH_DATE = $(shell date $${SOURCE_DATE_EPOCH:+-d "@$$SOURCE_DATE_EPOCH"} "+%Y-%m-%d %T")
++SH_NOW = $(shell echo $${SOURCE_DATE_EPOCH:-$(shell $(NOW))})
+ 
+ ifeq ($(NS_USE_GCC)_$(OS_ARCH),_WINNT)
+ 	SUF = i64
+
