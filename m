From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] perl: use the target OS when configuring extensions
Date: Mon, 21 Dec 2026 19:35:48 +0000
Message-ID: <605667.patch.7de2c3c9a60c@nixpkgs.nixlore.dev>
In-Reply-To: <605667@nixpkgs.nixlore.dev>
References: <605667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605667/commits/7de2c3c9a60cb68f64b866e617f99cdb7876a9fd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../interpreters/perl/interpreter.nix         |  3 +
 .../interpreters/perl/perl-cross-osname.patch | 70 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/interpreters/perl/perl-cross-osname.patch

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 128199bfcdfc..d34553995149 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -411,6 +411,9 @@ stdenv.mkDerivation (
 
       # https://github.com/arsv/perl-cross/pull/182
       ./perl-cross-static.patch
+
+      # https://github.com/arsv/perl-cross/pull/185
+      ./perl-cross-osname.patch
     ];
 
     depsBuildBuild = [
diff --git a/pkgs/development/interpreters/perl/perl-cross-osname.patch b/pkgs/development/interpreters/perl/perl-cross-osname.patch
new file mode 100644
index 000000000000..b44ff542486e
--- /dev/null
+++ b/pkgs/development/interpreters/perl/perl-cross-osname.patch
@@ -0,0 +1,70 @@
+diff --git a/Makefile b/Makefile
+index 9fee8ed..cf8b91a 100644
+--- a/Makefile
++++ b/Makefile
+@@ -248,6 +248,9 @@ $(dynamic_modules) $(disabled_dynamic): %/pm_to_blib: | %/Makefile
+ 	$(MAKE) -C $(dir $@) PERL_CORE=1 LIBPERL=$(LIBPERL) LINKTYPE=dynamic
+ 	@touch $@
+ 
++# Match buildcustomize.pl when running extension Makefile.PL scripts.
++makefile_pl = $(if $(CROSS),-MTargetConfig) Makefile.PL
++
+ # Make sure re.pm and lib.pm are available for Makefile.PLs to use
+ lib/re.pm: ext/re/re.pm
+ 	cp -f ext/re/re.pm lib/re.pm
+@@ -256,7 +259,7 @@ lib/lib.pm: dist/lib/pm_to_blib
+ 
+ dist/lib/Makefile: dist/lib/Makefile.PL cflags config.h $(CONFIGPM) | miniperl$X
+ 	$(eval top=$(shell echo $(dir $@) | sed -re 's![^/]+!..!g'))
+-	cd $(dir $@) && $(top)miniperl_top -I$(top)lib Makefile.PL \
++	cd $(dir $@) && $(top)miniperl_top -I$(top)lib $(makefile_pl) \
+ 	 PERL_CORE=1 LIBPERL_A=$(LIBPERL) PERL="$(top)miniperl_top"
+ 
+ preplibrary = miniperl$X lib/re.pm lib/lib.pm
+@@ -264,7 +267,7 @@ preplibrary = miniperl$X lib/re.pm lib/lib.pm
+ # ext/re needs LINKTYPE when choosing its compiler flags in Makefile.PL.
+ %/Makefile: %/Makefile.PL cflags config.h $(CONFIGPM) | $(XSUBPP) $(preplibrary)
+ 	$(eval top=$(shell echo $(dir $@) | sed -re 's![^/]+!..!g'))
+-	cd $(dir $@) && $(top)miniperl_top -I$(top)lib Makefile.PL \
++	cd $(dir $@) && $(top)miniperl_top -I$(top)lib $(makefile_pl) \
+ 	 $(if $(filter $*,$(fullpath_static_ext)),LINKTYPE=static) \
+ 	 INSTALLDIRS=perl INSTALLMAN1DIR=none INSTALLMAN3DIR=none \
+ 	 PERL_CORE=1 LIBPERL_A=$(LIBPERL) PERL="$(top)miniperl_top"
+@@ -327,7 +330,7 @@ lib/ExtUtils/xsubpp: dist/ExtUtils-ParseXS/lib/ExtUtils/xsubpp
+ cpan/ExtUtils-ParseXS/Makefile cpan/ExtUtils-Constant/Makefile: \
+ 		%/Makefile: %/Makefile.PL cflags $(CONFIGPM) | $(preplibrary)
+ 	$(eval top=$(shell echo $(dir $@) | sed -re 's![^/]+!..!g'))
+-	cd $(dir $@) && $(top)miniperl_top Makefile.PL PERL_CORE=1 PERL=$(top)miniperl_top
++	cd $(dir $@) && $(top)miniperl_top $(makefile_pl) PERL_CORE=1 PERL=$(top)miniperl_top
+ 
+ cpan/List-Util/pm_to_blib: | ext/DynaLoader/pm_to_blib
+ 
+diff --git a/cnf/configure b/cnf/configure
+index 2f451c6..d92817b 100755
+--- a/cnf/configure
++++ b/cnf/configure
+@@ -101,7 +101,10 @@ fi
+ 
+ 
+ if [ "$mode" = 'native' -o "$mode" = 'buildmini' -o "$mode" = "target" ]; then
+-	test "$mode" = "target" && define usecrosscompile 'define'
++	if [ "$mode" = "target" ]; then
++		define usecrosscompile 'define'
++		test -f xconfig.sh && define hostosname "$( . ./xconfig.sh; echo "$osname" )"
++	fi
+ 	define targetarch "$targetarch"
+ 
+ 	. $base/configure_version.sh
+diff --git a/cnf/stub/TargetConfig.pm b/cnf/stub/TargetConfig.pm
+new file mode 100644
+index 0000000..95640dc
+--- /dev/null
++++ b/cnf/stub/TargetConfig.pm
+@@ -0,0 +1,7 @@
++package TargetConfig;
++
++use Config;
++
++$^O = $Config{osname} if $Config{osname};
++
++1;
