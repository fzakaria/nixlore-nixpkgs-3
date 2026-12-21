From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] perl: fix static extensions and musl locales in cross builds
Date: Mon, 21 Dec 2026 19:35:47 +0000
Message-ID: <605667.patch.985ef5d64ef7@nixpkgs.nixlore.dev>
In-Reply-To: <605667@nixpkgs.nixlore.dev>
References: <605667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605667/commits/985ef5d64ef71af9a5203b5882b7cfa45c7e15cb
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193547.j3bUV4_nsMP_vrvy6JE5XowmBQFMdsdc6yABcUDOSXo@z>

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../interpreters/perl/interpreter.nix         | 12 ++++
 .../interpreters/perl/perl-cross-static.patch | 69 +++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/interpreters/perl/perl-cross-static.patch

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index fbe7a1847b62..128199bfcdfc 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -214,6 +214,15 @@ stdenv.mkDerivation (
         "-A"
         "clear:d_crypt_r"
       ]
+      ++ lib.optionals (crossCompiling && stdenv.hostPlatform.isMusl) [
+        # musl separates mixed locale categories with semicolons.
+        # https://github.com/arsv/perl-cross/pull/183
+        "-Ud_perl_lc_all_uses_name_value_pairs"
+        "-Dd_perl_lc_all_separator"
+        ''-Dperl_lc_all_separator=";"''
+        "-Dd_perl_lc_all_category_positions_init"
+        "-Dperl_lc_all_category_positions_init={0,1,2,3,4,5}"
+      ]
       ++ lib.optionals (stdenv.hostPlatform.isFreeBSD && crossCompiling && enableCrypt) [
         # https://github.com/Perl/perl5/issues/22295
         # configure cannot figure out that we have crypt automatically, but we really do
@@ -399,6 +408,9 @@ stdenv.mkDerivation (
       ./cross-fdopendir.patch
 
       ./perl-cross-1.6.4--5.42.3.patch
+
+      # https://github.com/arsv/perl-cross/pull/182
+      ./perl-cross-static.patch
     ];
 
     depsBuildBuild = [
diff --git a/pkgs/development/interpreters/perl/perl-cross-static.patch b/pkgs/development/interpreters/perl/perl-cross-static.patch
new file mode 100644
index 000000000000..8716dad6fc12
--- /dev/null
+++ b/pkgs/development/interpreters/perl/perl-cross-static.patch
@@ -0,0 +1,69 @@
+diff --git a/Makefile b/Makefile
+index 4b80079..9fee8ed 100644
+--- a/Makefile
++++ b/Makefile
+@@ -241,7 +241,7 @@ ext/DynaLoader/pm_to_blib: %/pm_to_blib: | %/Makefile
+ ext/DynaLoader/Makefile: config.h | dist/lib/pm_to_blib
+ 
+ $(static_modules): %/pm_to_blib: | %/Makefile $(nonxs_tgt)
+-	$(MAKE) -C $(dir $@) PERL_CORE=1 LIBPERL=$(LIBPERL) LINKTYPE=static static
++	$(MAKE) -C $(dir $@) PERL_CORE=1 LIBPERL=$(LIBPERL) LINKTYPE=static static pm_to_blib
+ 	@touch $@
+ 
+ $(dynamic_modules) $(disabled_dynamic): %/pm_to_blib: | %/Makefile
+@@ -261,9 +261,11 @@ dist/lib/Makefile: dist/lib/Makefile.PL cflags config.h $(CONFIGPM) | miniperl$X
+ 
+ preplibrary = miniperl$X lib/re.pm lib/lib.pm
+ 
++# ext/re needs LINKTYPE when choosing its compiler flags in Makefile.PL.
+ %/Makefile: %/Makefile.PL cflags config.h $(CONFIGPM) | $(XSUBPP) $(preplibrary)
+ 	$(eval top=$(shell echo $(dir $@) | sed -re 's![^/]+!..!g'))
+ 	cd $(dir $@) && $(top)miniperl_top -I$(top)lib Makefile.PL \
++	 $(if $(filter $*,$(fullpath_static_ext)),LINKTYPE=static) \
+ 	 INSTALLDIRS=perl INSTALLMAN1DIR=none INSTALLMAN3DIR=none \
+ 	 PERL_CORE=1 LIBPERL_A=$(LIBPERL) PERL="$(top)miniperl_top"
+ 
+diff --git a/Makefile.config.SH b/Makefile.config.SH
+index f0f0d17..e1de573 100755
+--- a/Makefile.config.SH
++++ b/Makefile.config.SH
+@@ -46,12 +46,6 @@ ifprefixed() {
+ 	fi
+ }
+ 
+-if [ "$usedl" = 'undef' ]; then
+-	dynaloader=''
+-else
+-	dynaloader="DynaLoader"
+-fi
+-
+ cflags="-DPERL_CORE $ccflags $optimize"
+ test "$useshrplib" = 'true' && cflags="$cflags $cccdlflags"
+ 
+@@ -122,7 +116,7 @@ cat >> Makefile.config <<END
+ package = $package
+ perlname = $perlname
+ version = $version
+-dynaloader = $dynaloader
++dynaloader = DynaLoader
+ useshrplib = $useshrplib
+ soname = $soname
+ patchset = $package-$version
+diff --git a/cnf/configure_misc.sh b/cnf/configure_misc.sh
+index ff10bce..afb620d 100644
+--- a/cnf/configure_misc.sh
++++ b/cnf/configure_misc.sh
+@@ -33,7 +33,12 @@ define usemmldlt 'define'
+ 
+ # Used by modules?
+ define dlext 'so'
+-define dlsrc 'dl_dlopen.xs'
++# Perl modules use DynaLoader::boot_DynaLoader to distinguish perl from miniperl.
++if [ "$usedl" = 'undef' ]; then
++	define dlsrc 'dl_none.xs'
++else
++	define dlsrc 'dl_dlopen.xs'
++fi
+ 
+ # Required by lib/Config.t, and configpm may use these.
+ # Empty values pass tests but essentially disable the code
