From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up forgotten files
Date: Tue, 26 Apr 2016 15:03:10 +0000
Message-ID: <14864.c214774853@nixpkgs.nixlore.dev>
In-Reply-To: <14864@nixpkgs.nixlore.dev>
References: <14864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14864#issuecomment-214774853
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, I ran a script over the repo to find files that haven't been touched since 2010 or earlier:

```
1080650812 | 01a1658 | Eelco Dolstra | Tue Mar 30 12:46:52 2004 +0000 | pkgs/test/simple/default.nix
1081116161 | beaff0a | Eelco Dolstra | Sun Apr 4 22:02:41 2004 +0000 | pkgs/test/rpath/default.nix
1081116161 | beaff0a | Eelco Dolstra | Sun Apr 4 22:02:41 2004 +0000 | pkgs/test/rpath/src/hello1.c
1081116161 | beaff0a | Eelco Dolstra | Sun Apr 4 22:02:41 2004 +0000 | pkgs/test/rpath/src/hello2.cc
1081116161 | beaff0a | Eelco Dolstra | Sun Apr 4 22:02:41 2004 +0000 | pkgs/test/rpath/src/hello3.c
1081116161 | beaff0a | Eelco Dolstra | Sun Apr 4 22:02:41 2004 +0000 | pkgs/test/rpath/src/text.c
1081424967 | a1c5ff3 | Eelco Dolstra | Thu Apr 8 11:49:27 2004 +0000 | pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/docbook-ebnf.cat
1095338290 | 5808ac7 | Eelco Dolstra | Thu Sep 16 12:38:10 2004 +0000 | pkgs/build-support/make-symlinks/default.nix
1106332506 | e03984a | Eelco Dolstra | Fri Jan 21 18:35:06 2005 +0000 | pkgs/os-specific/linux/procps/makefile.patch
1108489485 | 1dcbda3 | Eelco Dolstra | Tue Feb 15 17:44:45 2005 +0000 | pkgs/development/libraries/qt-3/setup-hook.sh
1109763109 | 6e0861d | Eelco Dolstra | Wed Mar 2 11:31:49 2005 +0000 | pkgs/development/libraries/qt-3/strip.patch
1109870398 | 9efa069 | Eelco Dolstra | Thu Mar 3 17:19:58 2005 +0000 | pkgs/build-support/mono-dll-fixer/dll-fixer.pl
1131815151 | ea95a05 | Eelco Dolstra | Sat Nov 12 17:05:51 2005 +0000 | pkgs/development/libraries/Xaw3d/config.patch
1131822457 | dae499b | Armijn Hemel | Sat Nov 12 19:07:37 2005 +0000 | pkgs/development/libraries/qt-3/qt-pwd.patch
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/applications/graphics/batik/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/build-support/make-symlinks/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/compilers/ocaml/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/eclipse/jdt-sdk/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/gtkmozembed-sharp/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/cup/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/httpunit/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/javasvn/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/jdom/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/lucene/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/mockobjects/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/libraries/java/saxon/unzip-builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/development/tools/java/jclasslib/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/servers/http/jetty/bin-builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/servers/http/tomcat/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/stdenv/generic/default-builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/test/rpath/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/test/simple/builder.sh
1133791869 | 82e6783 | Eelco Dolstra | Mon Dec 5 14:11:09 2005 +0000 | pkgs/tools/misc/getopt/builder.sh
1134489194 | 7fc7663 | Armijn Hemel | Tue Dec 13 15:53:14 2005 +0000 | pkgs/os-specific/linux/procps/procps-build.patch
1138900027 | 1fa4c66 | Christof Douma | Thu Feb 2 17:07:07 2006 +0000 | pkgs/development/tools/build-managers/mk/builder.sh
1138911251 | 3c68c34 | Christof Douma | Thu Feb 2 20:14:11 2006 +0000 | pkgs/development/compilers/qcmm/qcmm.patch
1141204702 | ebe59d3 | Merijn de Jonge | Wed Mar 1 09:18:22 2006 +0000 | pkgs/development/compilers/ocaml/configure-3.08.0
1145485979 | 67d9dfd | Roy van den Broek | Wed Apr 19 22:32:59 2006 +0000 | pkgs/development/libraries/martyr/builder.sh
1145729317 | 3c8a7d9 | Roy van den Broek | Sat Apr 22 18:08:37 2006 +0000 | pkgs/development/libraries/clearsilver/builder.sh
1149242959 | 08d3840c | Eelco Dolstra | Fri Jun 2 10:09:19 2006 +0000 | pkgs/development/compilers/visual-c++/test/hello.c
1149535571 | 5883839 | Eelco Dolstra | Mon Jun 5 19:26:11 2006 +0000 | maintainers/scripts/map-files.pl
1149535571 | 5883839 | Eelco Dolstra | Mon Jun 5 19:26:11 2006 +0000 | pkgs/development/compilers/visual-c++/filemap
1149536414 | d571eaa | Eelco Dolstra | Mon Jun 5 19:40:14 2006 +0000 | pkgs/development/compilers/visual-c++/default.nix
1149545032 | 1a9b6bb | Eelco Dolstra | Mon Jun 5 22:03:52 2006 +0000 | pkgs/development/compilers/visual-c++/test/default.nix
1149545032 | 1a9b6bb | Eelco Dolstra | Mon Jun 5 22:03:52 2006 +0000 | pkgs/development/misc/windows-sdk/default.nix
1153168502 | bb3cfbe | Martin Bravenboer | Mon Jul 17 20:35:02 2006 +0000 | pkgs/tools/graphics/transfig/patch-fig2dev-Imakefile
1153168502 | bb3cfbe | Martin Bravenboer | Mon Jul 17 20:35:02 2006 +0000 | pkgs/tools/graphics/transfig/patch-fig2dev-dev-Imakefile
1153168875 | c79c39f | Martin Bravenboer | Mon Jul 17 20:41:15 2006 +0000 | pkgs/tools/graphics/transfig/patch-fig2dev-dev-gensvg.c
1153168875 | c79c39f | Martin Bravenboer | Mon Jul 17 20:41:15 2006 +0000 | pkgs/tools/graphics/transfig/patch-fig2dev-fig2dev.h
1153168875 | c79c39f | Martin Bravenboer | Mon Jul 17 20:41:15 2006 +0000 | pkgs/tools/graphics/transfig/patch-transfig-Imakefile
1154945859 | a2c118e | Eelco Dolstra | Mon Aug 7 10:17:39 2006 +0000 | pkgs/development/libraries/Xaw3d/laylex.patch
1155764066 | 536a81c | Eelco Dolstra | Wed Aug 16 21:34:26 2006 +0000 | pkgs/development/misc/windows-sdk/filemap
1158240246 | 8e5b302 | Eelco Dolstra | Thu Sep 14 13:24:06 2006 +0000 | pkgs/development/libraries/qt-3/xrandr.patch
1161255280 | c696045 | Eelco Dolstra | Thu Oct 19 10:54:40 2006 +0000 | pkgs/os-specific/linux/dietlibc/pc.patch
1167243473 | 7a79d1f | Eelco Dolstra | Wed Dec 27 18:17:53 2006 +0000 | pkgs/build-support/mono-dll-fixer/builder.sh
1167243473 | 7a79d1f | Eelco Dolstra | Wed Dec 27 18:17:53 2006 +0000 | pkgs/build-support/mono-dll-fixer/default.nix
1169476698 | f320c2c | Eelco Dolstra | Mon Jan 22 14:38:18 2007 +0000 | pkgs/os-specific/linux/dietlibc/dns64.patch
1169476698 | f320c2c | Eelco Dolstra | Mon Jan 22 14:38:18 2007 +0000 | pkgs/os-specific/linux/dietlibc/no-wchar.patch
1169503814 | 44a1817 | Eelco Dolstra | Mon Jan 22 22:10:14 2007 +0000 | pkgs/os-specific/linux/dietlibc/x86_64-lseek64.patch
1170687315 | 6c92bad | Eelco Dolstra | Mon Feb 5 14:55:15 2007 +0000 | pkgs/applications/editors/emacs-modes/cua/builder.sh
1173362816 | 0f19802 | Mart Kolthof | Thu Mar 8 14:06:56 2007 +0000 | pkgs/development/libraries/cil-aterm/cil-aterm-1.3.6.patch
1174057108 | d8cd974 | Eelco Dolstra | Fri Mar 16 14:58:28 2007 +0000 | pkgs/os-specific/linux/libnscd/default.nix
1175974199 | 3833fe5 | Eelco Dolstra | Sat Apr 7 19:29:59 2007 +0000 | pkgs/os-specific/linux/pam_devperm/default.nix
1184946654 | 5e12937 | Wouter den Breejen | Fri Jul 20 15:50:54 2007 +0000 | pkgs/os-specific/linux/e3cfsprogs/e3cfsprogs-1.39_bin_links.patch
1184946654 | 5e12937 | Wouter den Breejen | Fri Jul 20 15:50:54 2007 +0000 | pkgs/os-specific/linux/e3cfsprogs/e3cfsprogs-1.39_etc.patch
1185128566 | f65b58c | Armijn Hemel | Sun Jul 22 18:22:46 2007 +0000 | pkgs/development/libraries/clanlib/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/compilers/abc/jasmin/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/compilers/abc/polyglot/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/compilers/abc/soot/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/aterm/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/cup/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/javasvn/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/jdom/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/jjtraveler/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/lucene/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/development/libraries/java/shared-objects/default.nix
1187958756 | a0159de | Eelco Dolstra | Fri Aug 24 12:32:36 2007 +0000 | pkgs/tools/text/xml/sablotron/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/compilers/jikes/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/libraries/cil-aterm/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/libraries/java/mockobjects/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/libraries/java/saxon/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/libraries/libcdaudio/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/libraries/pangoxsl/default.nix
1188219693 | 607b0d3 | Eelco Dolstra | Mon Aug 27 13:01:33 2007 +0000 | pkgs/development/tools/java/jclasslib/default.nix
1188223180 | d39fd2a | Eelco Dolstra | Mon Aug 27 13:59:40 2007 +0000 | pkgs/os-specific/linux/kernel-headers-cross/default.nix
1188558845 | d804632 | Eelco Dolstra | Fri Aug 31 11:14:05 2007 +0000 | pkgs/tools/networking/netselect/default.nix
1189505707 | 8f4d857 | Eelco Dolstra | Tue Sep 11 10:15:07 2007 +0000 | pkgs/os-specific/linux/ifplugd/interface.patch
1190407423 | ebacd32 | Eelco Dolstra | Fri Sep 21 20:43:43 2007 +0000 | pkgs/development/libraries/gd/default.nix
1190564936 | 2c25696 | Michael Raskin | Sun Sep 23 16:28:56 2007 +0000 | pkgs/tools/misc/timidity/timidity.cfg
1192784821 | 54111f8 | Eelco Dolstra | Fri Oct 19 09:07:01 2007 +0000 | pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
1193162170 | 02f39c0 | Wouter den Breejen | Tue Oct 23 17:56:10 2007 +0000 | pkgs/os-specific/linux/e3cfsprogs/builder.sh
1195579644 | 040966d | Wouter den Breejen | Tue Nov 20 17:27:24 2007 +0000 | pkgs/applications/misc/xpdf/xpdf-3.02-protection.patch
1197668392 | 1b3aa64 | Eelco Dolstra | Fri Dec 14 21:39:52 2007 +0000 | pkgs/development/libraries/readline/shobj-darwin.patch
1201549519 | bf29533 | Yury G. Kudryashov | Mon Jan 28 19:45:19 2008 +0000 | pkgs/development/libraries/iniparser/no-usr.patch
1201549874 | 6e74bb5 | Yury G. Kudryashov | Mon Jan 28 19:51:14 2008 +0000 | pkgs/servers/fingerd/bsd-fingerd/ubuntu-0.17-9.patch
1201549874 | 6e74bb5 | Yury G. Kudryashov | Mon Jan 28 19:51:14 2008 +0000 | pkgs/tools/networking/bsd-finger/ubuntu-0.17-9.patch
1201605086 | 28ab0dd | Sander van der Burg | Tue Jan 29 11:11:26 2008 +0000 | pkgs/servers/http/jboss/jdbc/mysql/default.nix
1201722582 | 81aac8d | Yury G. Kudryashov | Wed Jan 30 19:49:42 2008 +0000 | pkgs/applications/graphics/gqview/default.nix
1202395147 | 4c59a67 | Eelco Dolstra | Thu Feb 7 14:39:07 2008 +0000 | pkgs/tools/misc/man/share.patch
1202680441 | df326e6 | Ludovic Courtès | Sun Feb 10 21:54:01 2008 +0000 | pkgs/tools/networking/vpnc/makefile.patch
1203255870 | 4d86923 | Ludovic Courtès | Sun Feb 17 13:44:30 2008 +0000 | pkgs/applications/version-management/arch/configure-tmpdir.patch
1203506219 | c9c4108 | Ludovic Courtès | Wed Feb 20 11:16:59 2008 +0000 | pkgs/applications/editors/emacs-modes/bbdb/install-infodir.patch
1203602479 | c9f2559 | Eelco Dolstra | Thu Feb 21 14:01:19 2008 +0000 | pkgs/tools/text/replace/malloc.patch
1204238197 | 66738cc | Eelco Dolstra | Thu Feb 28 22:36:37 2008 +0000 | pkgs/build-support/fetchcvs/default.nix
1204541720 | f30f361 | Eelco Dolstra | Mon Mar 3 10:55:20 2008 +0000 | pkgs/development/libraries/libmpcdec/default.nix
1205242827 | 3d2fe23 | Tobias Hammerschmidt | Tue Mar 11 13:40:27 2008 +0000 | pkgs/development/eclipse/jdt-sdk/default.nix
1205335194 | 2d75587 | Ludovic Courtès | Wed Mar 12 15:19:54 2008 +0000 | pkgs/tools/typesetting/docbook2x/db2x_texixml-to-stdout.patch
1206572056 | c7090b1 | Ludovic Courtès | Wed Mar 26 22:54:16 2008 +0000 | pkgs/tools/graphics/ploticus/ploticus-install.patch
1206611163 | 9f0f6cb | Tobias Hammerschmidt | Thu Mar 27 09:46:03 2008 +0000 | pkgs/development/libraries/java/hsqldb/default.nix
1207058574 | 415a837 | Ludovic Courtès | Tue Apr 1 14:02:54 2008 +0000 | pkgs/os-specific/linux/hibernate/gen-manpages.patch
1207058574 | 415a837 | Ludovic Courtès | Tue Apr 1 14:02:54 2008 +0000 | pkgs/os-specific/linux/hibernate/install.patch
1207071091 | 9231ea9 | Ludovic Courtès | Tue Apr 1 17:31:31 2008 +0000 | pkgs/os-specific/linux/hibernate/hibernate.patch
1207142935 | 99d512a | Sander van der Burg | Wed Apr 2 13:28:55 2008 +0000 | pkgs/build-support/fetchsvnssh/builder.sh
1207142935 | 99d512a | Sander van der Burg | Wed Apr 2 13:28:55 2008 +0000 | pkgs/build-support/fetchsvnssh/default.nix
1207512280 | 07e3e56 | Ludovic Courtès | Sun Apr 6 20:04:40 2008 +0000 | pkgs/applications/version-management/cvsps/01_ignoretrunk.dpatch
1207512280 | 07e3e56 | Ludovic Courtès | Sun Apr 6 20:04:40 2008 +0000 | pkgs/applications/version-management/cvsps/02_dynamicbufferalloc.dpatch
1207512280 | 07e3e56 | Ludovic Courtès | Sun Apr 6 20:04:40 2008 +0000 | pkgs/applications/version-management/cvsps/03_diffoptstypo.dpatch
1209320457 | 52c3910 | Marc Weber | Sun Apr 27 18:20:57 2008 +0000 | pkgs/development/tools/misc/cproto/cproto_patch
1212070595 | 2524504 | Eelco Dolstra | Thu May 29 14:16:35 2008 +0000 | pkgs/development/tools/misc/binutils/new-dtags.patch
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/filtered-requirements.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/full-requirements.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/grab-url.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/lib-cache.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/make-clean-dir.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/requirements.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/retrieve-file-link.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/retrieve-meta-yaml.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/retrieve-modulepage.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/source-download-link.sh
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/usage.txt
1212394898 | b98a144 | Michael Raskin | Mon Jun 2 08:21:38 2008 +0000 | pkgs/development/perl-modules/expression-generator/write-nix-expression.sh
1212672945 | 13463a6 | Pjotr Prins | Thu Jun 5 13:35:45 2008 +0000 | pkgs/applications/science/biology/mrbayes/builder.sh
1212847337 | ff704a0 | Ludovic Courtès | Sat Jun 7 14:02:17 2008 +0000 | pkgs/development/tools/profiling/sysprof/configure.patch
1215359170 | 76f9b0f | Sander van der Burg | Sun Jul 6 15:46:10 2008 +0000 | pkgs/build-support/fetchsvnssh/sshsubversion.exp
1215767614 | 57030a2 | Ludovic Courtès | Fri Jul 11 09:13:34 2008 +0000 | pkgs/development/tools/analysis/splint/tmpdir.patch
1216991091 | a2613e9 | Eelco Dolstra | Fri Jul 25 13:04:51 2008 +0000 | pkgs/tools/cd-dvd/dvd+rw-tools/default.nix
1217851464 | 6dd7896 | Sander van der Burg | Mon Aug 4 12:04:24 2008 +0000 | pkgs/servers/http/tomcat/jdbc/mysql/default.nix
1217956595 | 0e25bb6 | Nicolas Pierron | Tue Aug 5 17:16:35 2008 +0000 | pkgs/test/mkOption/declare.nix
1217956595 | 0e25bb6 | Nicolas Pierron | Tue Aug 5 17:16:35 2008 +0000 | pkgs/test/mkOption/keep.ref
1217956595 | 0e25bb6 | Nicolas Pierron | Tue Aug 5 17:16:35 2008 +0000 | pkgs/test/mkOption/merge.ref
1217956595 | 0e25bb6 | Nicolas Pierron | Tue Aug 5 17:16:35 2008 +0000 | pkgs/test/mkOption/test.sh
1218571055 | 7493ae8 | Eelco Dolstra | Tue Aug 12 19:57:35 2008 +0000 | pkgs/development/libraries/libtommath/default.nix
1219056616 | 5479dfe | Marc Weber | Mon Aug 18 10:50:16 2008 +0000 | pkgs/applications/audio/beast/patch.patch
1219420401 | eebb241 | Eelco Dolstra | Fri Aug 22 15:53:21 2008 +0000 | pkgs/build-support/fetchurl/write-mirror-list.sh
1221731011 | 35cc272 | Eelco Dolstra | Thu Sep 18 09:43:31 2008 +0000 | pkgs/tools/misc/grub/symlink.patch
1221814337 | a9ad71d | Ludovic Courtès | Fri Sep 19 08:52:17 2008 +0000 | pkgs/tools/typesetting/lout/builder.sh
1222876642 | ccf99b2 | Michael Raskin | Wed Oct 1 15:57:22 2008 +0000 | pkgs/build-support/src-only/default.nix
1223197166 | cb54696 | Pjotr Prins | Sun Oct 5 08:59:26 2008 +0000 | pkgs/development/libraries/lesstif/c-missing_xm_h.patch
1223197166 | cb54696 | Pjotr Prins | Sun Oct 5 08:59:26 2008 +0000 | pkgs/development/libraries/lesstif/c-render_table_crash.patch
1223197166 | cb54696 | Pjotr Prins | Sun Oct 5 08:59:26 2008 +0000 | pkgs/development/libraries/lesstif/c-xpmpipethrough.patch
1223392326 | 3ce5cba | Pjotr Prins | Tue Oct 7 15:12:06 2008 +0000 | pkgs/applications/science/biology/mrbayes/default.nix
1228314175 | e442925 | Ludovic Courtès | Wed Dec 3 14:22:55 2008 +0000 | pkgs/tools/networking/jnettop/no-dns-resolution.patch
1231794727 | 6fb2975 | Peter Simons | Mon Jan 12 21:12:07 2009 +0000 | pkgs/applications/misc/truecrypt/builder.sh
1233078367 | da4fb57 | Eelco Dolstra | Tue Jan 27 17:46:07 2009 +0000 | pkgs/development/libraries/aterm/max-long.patch
1234859001 | 7ba68d9 | Pjotr Prins | Tue Feb 17 08:23:21 2009 +0000 | pkgs/applications/science/biology/ncbi-tools/default.nix
1235661733 | 17e2100 | Pjotr Prins | Thu Feb 26 15:22:13 2009 +0000 | pkgs/applications/science/biology/paml/default.nix
1236086860 | fcad0b0 | Eelco Dolstra | Tue Mar 3 13:27:40 2009 +0000 | pkgs/data/documentation/rnrs/common.nix
1236778458 | 7ab993d | Eelco Dolstra | Wed Mar 11 13:34:18 2009 +0000 | pkgs/development/perl-modules/catalyst-fix-chunked-encoding.patch
1237126281 | d9cfe67 | Ludovic Courtès | Sun Mar 15 14:11:21 2009 +0000 | pkgs/tools/networking/lsh/pam-service-name.patch
1238163203 | 7a0f6b1 | Eelco Dolstra | Fri Mar 27 14:13:23 2009 +0000 | pkgs/tools/package-management/checkinstall/empty-dirs.patch
1238190586 | 3c381aa | Eelco Dolstra | Fri Mar 27 21:49:46 2009 +0000 | pkgs/tools/package-management/checkinstall/missing-functions.patch
1238751289 | 6a469ac | Rob Vermaas | Fri Apr 3 09:34:49 2009 +0000 | pkgs/development/compilers/meta-environment/meta-build-env/default.nix
1239175782 | 686147d | Lluís Batlle i Rossell | Wed Apr 8 07:29:42 2009 +0000 | pkgs/tools/misc/bc/readlinefix.patch
1239721051 | 6a18dca | Eelco Dolstra | Tue Apr 14 14:57:31 2009 +0000 | pkgs/tools/package-management/checkinstall/etc-dirs.patch
1239922236 | a81a4cf | Lluís Batlle i Rossell | Thu Apr 16 22:50:36 2009 +0000 | pkgs/games/scorched3d/file-existence.patch
1240141621 | ffbb7c0 | Eelco Dolstra | Sun Apr 19 11:47:01 2009 +0000 | pkgs/tools/misc/ttf2pt1/gentoo-makefile.patch
1240231030 | 2cbc761 | Eelco Dolstra | Mon Apr 20 12:37:10 2009 +0000 | pkgs/build-support/builder-defs/template-composing+config.nix
1240355889 | 94d7d1f | Eelco Dolstra | Tue Apr 21 23:18:09 2009 +0000 | pkgs/development/compilers/strategoxt/0.16.nix
1240493470 | 7689a34 | Eelco Dolstra | Thu Apr 23 13:31:10 2009 +0000 | pkgs/development/libraries/qt-3/builder.sh
1240493470 | 7689a34 | Eelco Dolstra | Thu Apr 23 13:31:10 2009 +0000 | pkgs/os-specific/linux/dietlibc/builder.sh
1240493470 | 7689a34 | Eelco Dolstra | Thu Apr 23 13:31:10 2009 +0000 | pkgs/os-specific/linux/kernel-headers-cross/builder.sh
1241643837 | 1804d2b | Lluís Batlle i Rossell | Wed May 6 21:03:57 2009 +0000 | pkgs/applications/video/xvidcap/xlib.patch
1243548662 | f370647 | Ludovic Courtès | Thu May 28 22:11:02 2009 +0000 | pkgs/misc/ghostscript/urw-font-files.patch
1244208759 | d7b4e11 | Rob Vermaas | Fri Jun 5 13:32:39 2009 +0000 | pkgs/tools/misc/mcrl/default.nix
1246554361 | 17d75b8 | Peter Simons | Thu Jul 2 17:06:01 2009 +0000 | pkgs/development/libraries/buddy/gcc-4.3.3-fixes.patch
1246983225 | df4a8ea | Ludovic Courtès | Tue Jul 7 16:13:45 2009 +0000 | pkgs/applications/editors/emacs-modes/jdee/cedet-paths.patch
1247386251 | b69be98 | Michael Raskin | Sun Jul 12 08:10:51 2009 +0000 | pkgs/build-support/builder-defs/template-composing-builder.nix
1247504253 | 3a8a3c9 | Lluís Batlle i Rossell | Mon Jul 13 16:57:33 2009 +0000 | pkgs/tools/misc/grub/buggybios.patch
1247780310 | 179c941 | Ludovic Courtès | Thu Jul 16 21:38:30 2009 +0000 | pkgs/games/ball-and-paddle/getenv-decl.patch
1249034385 | 4f591cb | Ludovic Courtès | Fri Jul 31 09:59:45 2009 +0000 | pkgs/development/libraries/java/classpath/missing-casts.patch
1249948207 | 5a75fd2 | Ludovic Courtès | Mon Aug 10 23:50:07 2009 +0000 | pkgs/development/libraries/crypto++/dll.patch
1250844187 | a56fecb | Ludovic Courtès | Fri Aug 21 08:43:07 2009 +0000 | pkgs/applications/editors/emacs-modes/jdee/build-properties.patch
1250844187 | a56fecb | Ludovic Courtès | Fri Aug 21 08:43:07 2009 +0000 | pkgs/applications/editors/emacs-modes/jdee/elib-avltree.patch
1251065408 | 5a6e313 | Michael Raskin | Sun Aug 23 22:10:08 2009 +0000 | pkgs/build-support/upstream-updater/test-case.nix
1251815244 | f016a6b | Rob Vermaas | Tue Sep 1 14:27:24 2009 +0000 | pkgs/applications/editors/emacs-modes/stratego/builder.sh
1251815244 | f016a6b | Rob Vermaas | Tue Sep 1 14:27:24 2009 +0000 | pkgs/applications/editors/emacs-modes/stratego/default.nix
1251835921 | ef6a270 | Michael Raskin | Tue Sep 1 20:12:01 2009 +0000 | pkgs/build-support/builder-defs/template-bdp-uud.nix
1251835921 | ef6a270 | Michael Raskin | Tue Sep 1 20:12:01 2009 +0000 | pkgs/tools/networking/gvpe/src-info-for-default.nix
1252402521 | edd56d7 | Michael Raskin | Tue Sep 8 09:35:21 2009 +0000 | pkgs/build-support/upstream-updater/design.txt
1252405762 | 80e34c6 | Ludovic Courtès | Tue Sep 8 10:29:22 2009 +0000 | pkgs/tools/networking/lsh/lshd-no-root-login.patch
1252601876 | 3201717 | Marc Weber | Thu Sep 10 16:57:56 2009 +0000 | pkgs/misc/lilypond/findlib.patch
1252674978 | 491255b | Michael Raskin | Fri Sep 11 13:16:18 2009 +0000 | pkgs/build-support/upstream-updater/create-src-info-git.sh
1253086276 | 8afb393 | Rob Vermaas | Wed Sep 16 07:31:16 2009 +0000 | pkgs/tools/system/uptimed/no-var-spool-install.patch
1253286107 | 519b26b | Ludovic Courtès | Fri Sep 18 15:01:47 2009 +0000 | pkgs/development/libraries/nettle/cygwin.patch
1253466084 | 295c76b | Marc Weber | Sun Sep 20 17:01:24 2009 +0000 | pkgs/os-specific/linux/upstart/upstart-bash-completion
1253548526 | 8398a33 | Marc Weber | Mon Sep 21 15:55:26 2009 +0000 | pkgs/os-specific/linux/alsa-plugins/wrapper.nix
1254316258 | 1a95978 | Ludovic Courtès | Wed Sep 30 13:10:58 2009 +0000 | pkgs/development/libraries/slib/catalog-in-library-vicinity.patch
1254408537 | 0dbef3f | Sander van der Burg | Thu Oct 1 14:48:57 2009 +0000 | pkgs/development/libraries/freetts/default.nix
1255028448 | 342de50 | Nicolas Pierron | Thu Oct 8 19:00:48 2009 +0000 | maintainers/scripts/rebuild-amount.sh
1255954127 | 7323f9e | Sander van der Burg | Mon Oct 19 12:08:47 2009 +0000 | pkgs/development/libraries/java/gwt-dragdrop/default.nix
1255958063 | d1eb60f | Sander van der Burg | Mon Oct 19 13:14:23 2009 +0000 | pkgs/development/libraries/java/gwt-widgets/default.nix
1255963624 | 26a8597 | Ludovic Courtès | Mon Oct 19 14:47:04 2009 +0000 | pkgs/development/libraries/java/rhino/gcj-type-mismatch.patch
1256414287 | e618a80 | Michael Raskin | Sat Oct 24 19:58:07 2009 +0000 | pkgs/development/libraries/libx86/constants.patch
1256414287 | e618a80 | Michael Raskin | Sat Oct 24 19:58:07 2009 +0000 | pkgs/development/libraries/libx86/src-for-default.nix
1256414287 | e618a80 | Michael Raskin | Sat Oct 24 19:58:07 2009 +0000 | pkgs/development/libraries/libx86/src-info-for-default.nix
1257455451 | df69473 | Michael Raskin | Thu Nov 5 21:10:51 2009 +0000 | pkgs/os-specific/linux/directvnc/src-for-default.nix
1257455451 | df69473 | Michael Raskin | Thu Nov 5 21:10:51 2009 +0000 | pkgs/os-specific/linux/directvnc/src-info-for-default.nix
1257640332 | 4b27d28 | Lluís Batlle i Rossell | Sun Nov 8 00:32:12 2009 +0000 | pkgs/development/libraries/readline/link-against-ncurses.patch
1257640332 | 4b27d28 | Lluís Batlle i Rossell | Sun Nov 8 00:32:12 2009 +0000 | pkgs/misc/uboot/gas220.patch
1257676687 | e3204aa | Marco Maggesi | Sun Nov 8 10:38:07 2009 +0000 | pkgs/os-specific/linux/cryopid/default.nix
1258919505 | 585ba8c | Lluís Batlle i Rossell | Sun Nov 22 19:51:45 2009 +0000 | pkgs/build-support/gcc-cross-wrapper/add-flags
1258919505 | 585ba8c | Lluís Batlle i Rossell | Sun Nov 22 19:51:45 2009 +0000 | pkgs/build-support/gcc-cross-wrapper/ld-wrapper.sh
1260483592 | f3c2348 | Lluís Batlle i Rossell | Thu Dec 10 22:19:52 2009 +0000 | pkgs/applications/graphics/freepv/default.nix
1260545784 | f7fb372 | Lluís Batlle i Rossell | Fri Dec 11 15:36:24 2009 +0000 | pkgs/tools/cd-dvd/cdrkit/include-path.patch
1261769456 | 2323755 | Armijn Hemel | Fri Dec 25 19:30:56 2009 +0000 | pkgs/os-specific/linux/wireless-tools/default.nix
1261932548 | d993cf0 | Armijn Hemel | Sun Dec 27 16:49:08 2009 +0000 | pkgs/applications/networking/instant-messengers/pidgin/pidgin-makefile.patch
1262438931 | 1fd64ed | Sander van der Burg | Sat Jan 2 13:28:51 2010 +0000 | pkgs/development/libraries/java/dbus-java/default.nix
1262591252 | c5157f7 | Rob Vermaas | Mon Jan 4 07:47:32 2010 +0000 | pkgs/development/libraries/libjpeg/62.nix
1262591252 | c5157f7 | Rob Vermaas | Mon Jan 4 07:47:32 2010 +0000 | pkgs/development/libraries/libjpeg/builder.sh
1262767422 | 07393ba | Ludovic Courtès | Wed Jan 6 08:43:42 2010 +0000 | pkgs/development/interpreters/guile/gcov-file-name.patch
1263417108 | 675a8ed | Rob Vermaas | Wed Jan 13 21:11:48 2010 +0000 | pkgs/tools/compression/ncompress/makefile.patch
1263764095 | e68a8a9 | Armijn Hemel | Sun Jan 17 21:34:55 2010 +0000 | pkgs/development/libraries/qtscriptgenerator/qtscriptgenerator.gcc-4.4.patch
1263985730 | 98b73c1 | Ludovic Courtès | Wed Jan 20 11:08:50 2010 +0000 | pkgs/applications/version-management/cvs/getcwd-chroot.patch
1264084793 | a3e4c764 | Lluís Batlle i Rossell | Thu Jan 21 14:39:53 2010 +0000 | pkgs/development/libraries/lib3ds/default.nix
1264415691 | d1c34b3 | Lluís Batlle i Rossell | Mon Jan 25 10:34:51 2010 +0000 | pkgs/development/libraries/chmlib/default.nix
1264718067 | 8a57c8b | Ludovic Courtès | Thu Jan 28 22:34:27 2010 +0000 | pkgs/applications/audio/mpc123/use-gcc.patch
1265643591 | 8b5d0c8 | Eelco Dolstra | Mon Feb 8 15:39:51 2010 +0000 | pkgs/tools/package-management/checkinstall/scandir.patch
1265706565 | 10acccb | Rob Vermaas | Tue Feb 9 09:09:25 2010 +0000 | pkgs/development/libraries/tre/default.nix
1265711575 | a5cecee | Rob Vermaas | Tue Feb 9 10:32:55 2010 +0000 | pkgs/development/libraries/libmilter/install.patch
1265711864 | 66e655f | Rob Vermaas | Tue Feb 9 10:37:44 2010 +0000 | pkgs/development/libraries/libmilter/sharedlib.patch
1266457788 | 82b6608 | Marc Weber | Thu Feb 18 01:49:48 2010 +0000 | pkgs/development/tools/misc/ctags/wrapped.nix
1266826109 | ead553d | Lluís Batlle i Rossell | Mon Feb 22 08:08:29 2010 +0000 | pkgs/development/tools/misc/ddd/gcc44.patch
1266835609 | 4b22e9d | Michael Raskin | Mon Feb 22 10:46:49 2010 +0000 | pkgs/tools/graphics/cfdg/src-info-for-default.nix
1266936189 | fe7b877 | Eelco Dolstra | Tue Feb 23 14:43:09 2010 +0000 | pkgs/development/libraries/aterm/sizeof.patch
1267486295 | cc068f0 | Lluís Batlle i Rossell | Mon Mar 1 23:31:35 2010 +0000 | pkgs/applications/graphics/seg3d/cstdio.patch
1267713896 | 22065c1 | Lluís Batlle i Rossell | Thu Mar 4 14:44:56 2010 +0000 | pkgs/development/libraries/libxdg-basedir/default.nix
1268927249 | 42ef635 | Ludovic Courtès | Thu Mar 18 15:47:29 2010 +0000 | pkgs/development/tools/misc/dejagnu/wrapped-runtest-program-name.patch
1269415533 | 7a57a42 | Michael Raskin | Wed Mar 24 07:25:33 2010 +0000 | pkgs/applications/misc/xneur/src-info-for-default.nix
1270827612 | 6c37624 | Lluís Batlle i Rossell | Fri Apr 9 15:40:12 2010 +0000 | pkgs/tools/filesystems/curlftpfs/default.nix
1271614023 | 64249d4 | Alexander Tsamutali | Sun Apr 18 18:07:03 2010 +0000 | pkgs/development/libraries/libmad/pkgconfig.patch
1271847075 | e2a3747 | Eelco Dolstra | Wed Apr 21 10:51:15 2010 +0000 | pkgs/development/python-modules/pyxml/default.nix
1271847075 | e2a3747 | Eelco Dolstra | Wed Apr 21 10:51:15 2010 +0000 | pkgs/development/python-modules/stringtemplate/default.nix
1273173562 | 2c8783a | Lluís Batlle i Rossell | Thu May 6 19:19:22 2010 +0000 | pkgs/os-specific/windows/wxMSW-2.8/default.nix
1273409626 | 8b311ba | Lluís Batlle i Rossell | Sun May 9 12:53:46 2010 +0000 | pkgs/tools/networking/openssh/locale_archive.patch
1274302736 | d0b56ed | Yury G. Kudryashov | Wed May 19 20:58:56 2010 +0000 | pkgs/tools/security/dirmngr/default.nix
1274900470 | bddb72e | Marc Weber | Wed May 26 19:01:10 2010 +0000 | pkgs/development/libraries/postgis/pg_db_postgis_enable.sh
1274900470 | bddb72e | Marc Weber | Wed May 26 19:01:10 2010 +0000 | pkgs/development/libraries/postgis/pg_db_postgis_fix_or_load_sql_dump.sh
1274989443 | b085996 | David Guibert | Thu May 27 19:44:03 2010 +0000 | pkgs/development/tools/ocaml/omake/omake-build-0.9.8.5.diff
1274989443 | b085996 | David Guibert | Thu May 27 19:44:03 2010 +0000 | pkgs/development/tools/ocaml/omake/omake-lm_printf-gcc44.diff
1276604608 | 2b7faad | Sander van der Burg | Tue Jun 15 12:23:28 2010 +0000 | pkgs/build-support/vsenv/default.nix
1277193972 | f1ea4d1 | Ludovic Courtès | Tue Jun 22 08:06:12 2010 +0000 | pkgs/development/interpreters/guile/cpp-4.5.patch
1277236146 | 4e3d3b7 | David Guibert | Tue Jun 22 19:49:06 2010 +0000 | pkgs/development/tools/literate-programming/noweb/no-FAQ.patch
1277268603 | 6308953 | Michael Raskin | Wed Jun 23 04:50:03 2010 +0000 | pkgs/build-support/upstream-updater/create-src-info.sh
1277269087 | 44216c2 | Michael Raskin | Wed Jun 23 04:58:07 2010 +0000 | pkgs/build-support/upstream-updater/snippets.sh
1277934708 | 853212d | Michael Raskin | Wed Jun 30 21:51:48 2010 +0000 | pkgs/servers/http/4store/src-info-for-default.nix
1278277854 | 4789ced | Ludovic Courtès | Sun Jul 4 21:10:54 2010 +0000 | pkgs/tools/misc/idutils/nix-mapping.patch
1278277868 | 05dd21d | Ludovic Courtès | Sun Jul 4 21:11:08 2010 +0000 | pkgs/tools/system/mcron/install-vixie-programs.patch
1278539049 | 6b70173 | Lluís Batlle i Rossell | Wed Jul 7 21:44:09 2010 +0000 | pkgs/development/libraries/SDL_sound/default.nix
1278539049 | 6b70173 | Lluís Batlle i Rossell | Wed Jul 7 21:44:09 2010 +0000 | pkgs/games/gltron/gentoo-prototypes.patch
1279038742 | f0ef9cd | Ludovic Courtès | Tue Jul 13 16:32:22 2010 +0000 | pkgs/development/libraries/avahi/no-mkdir-localstatedir.patch
1279630387 | 0f53a3f | Eelco Dolstra | Tue Jul 20 12:53:07 2010 +0000 | pkgs/development/libraries/dbus/ignore-missing-includedirs.patch
1280318154 | 6609710 | Eelco Dolstra | Wed Jul 28 11:55:54 2010 +0000 | pkgs/data/documentation/rnrs/r3rs.nix
1280318154 | 6609710 | Eelco Dolstra | Wed Jul 28 11:55:54 2010 +0000 | pkgs/data/documentation/rnrs/r4rs.nix
1280318154 | 6609710 | Eelco Dolstra | Wed Jul 28 11:55:54 2010 +0000 | pkgs/data/documentation/rnrs/r5rs.nix
1280331301 | 749b860 | Eelco Dolstra | Wed Jul 28 15:35:01 2010 +0000 | pkgs/applications/misc/mrxvt/default.nix
1280331301 | 749b860 | Eelco Dolstra | Wed Jul 28 15:35:01 2010 +0000 | pkgs/applications/misc/multisync/default.nix
1280331301 | 749b860 | Eelco Dolstra | Wed Jul 28 15:35:01 2010 +0000 | pkgs/development/libraries/goocanvas/default.nix
1280739533 | fb6ca79 | Rob Vermaas | Mon Aug 2 08:58:53 2010 +0000 | pkgs/tools/misc/hdf5/bin-mv.patch
1281133648 | 492d64e | Eelco Dolstra | Fri Aug 6 22:27:28 2010 +0000 | pkgs/os-specific/linux/syslinux/perl-deps.patch
1281221065 | 87cbef9 | Michael Raskin | Sat Aug 7 22:44:25 2010 +0000 | pkgs/development/interpreters/spidermonkey/Makefile.extra
1281393768 | 456d3f4 | Lluís Batlle i Rossell | Mon Aug 9 22:42:48 2010 +0000 | pkgs/applications/science/math/yacas/gcc43.patch
1281541743 | 2b37d18 | Peter Simons | Wed Aug 11 15:49:03 2010 +0000 | pkgs/development/interpreters/python/2.7/search-path.patch
1281592792 | 284217c | David Guibert | Thu Aug 12 05:59:52 2010 +0000 | pkgs/tools/misc/ttmkfdir/cstring.patch
1282157763 | e9fd810 | Yury G. Kudryashov | Wed Aug 18 18:56:03 2010 +0000 | pkgs/development/tools/parsing/antlr/2.7.7-fixes.patch
1282395816 | ff0b54e | Lluís Batlle i Rossell | Sat Aug 21 13:03:36 2010 +0000 | pkgs/development/tools/misc/gnum4/s_isdir.patch
1282409605 | c68d102 | Lluís Batlle i Rossell | Sat Aug 21 16:53:25 2010 +0000 | pkgs/development/libraries/libmad/001-mips_removal_h_constraint.patch
1282638288 | d64e59b | Peter Simons | Tue Aug 24 08:24:48 2010 +0000 | pkgs/development/libraries/libmhash/autotools-define-conflict-debian-fix.patch
1282746351 | 9fa88c5 | Rob Vermaas | Wed Aug 25 14:25:51 2010 +0000 | pkgs/applications/misc/xpdf/libxpdf.patch
1282746351 | 9fa88c5 | Rob Vermaas | Wed Aug 25 14:25:51 2010 +0000 | pkgs/development/libraries/pdf2xml/pdf2xml.patch
1282828727 | 6e0911c | Eelco Dolstra | Thu Aug 26 13:18:47 2010 +0000 | pkgs/tools/networking/sitecopy/neon-29.patch
1283075933 | 94324d9 | Lluís Batlle i Rossell | Sun Aug 29 09:58:53 2010 +0000 | pkgs/os-specific/linux/procps/gnumake3.82.patch
1283097222 | 65e7754 | Lluís Batlle i Rossell | Sun Aug 29 15:53:42 2010 +0000 | pkgs/development/libraries/id3lib/id3lib-3.8.3-gcc43-1.patch
1284119411 | 9fd0fde | Ludovic Courtès | Fri Sep 10 11:50:11 2010 +0000 | pkgs/tools/networking/mailutils/path-to-cat.patch
1284474559 | 09c8566 | Yury G. Kudryashov | Tue Sep 14 14:29:19 2010 +0000 | pkgs/development/libraries/libmusicbrainz/gcc-4.x.patch
1284474577 | 2ecfb5c | Yury G. Kudryashov | Tue Sep 14 14:29:37 2010 +0000 | pkgs/development/libraries/libtunepimp/default.nix
1284555469 | 10376e7 | Yury G. Kudryashov | Wed Sep 15 12:57:49 2010 +0000 | pkgs/development/libraries/libmusicbrainz/2.x.nix
1285178674 | ca7165a | Yury G. Kudryashov | Wed Sep 22 18:04:34 2010 +0000 | pkgs/development/libraries/xbase/xbase-fixes.patch
1285529961 | 1f20ccb | Yury G. Kudryashov | Sun Sep 26 19:39:21 2010 +0000 | pkgs/development/libraries/libplist/swig.patch
1285530015 | 842e80d | Yury G. Kudryashov | Sun Sep 26 19:40:15 2010 +0000 | pkgs/development/libraries/liblastfmSF/default.nix
1285586371 | 732997b | Yury G. Kudryashov | Mon Sep 27 11:19:31 2010 +0000 | pkgs/development/compilers/aspectj/default.nix
1285713447 | cecffb9 | Lluís Batlle i Rossell | Tue Sep 28 22:37:27 2010 +0000 | pkgs/games/crack-attack/crack-attack-1.1.14-gcc43.patch
1285713447 | cecffb9 | Lluís Batlle i Rossell | Tue Sep 28 22:37:27 2010 +0000 | pkgs/games/crack-attack/crack-attack-1.1.14-glut.patch
1286231037 | bcba366 | Ludovic Courtès | Mon Oct 4 22:23:57 2010 +0000 | pkgs/misc/uboot/guruplug-usb-msd-multi-lun.patch
1286275152 | 0bd5f00 | Eelco Dolstra | Tue Oct 5 10:39:12 2010 +0000 | pkgs/servers/http/tomcat/5.0.nix
1286436552 | 0f5aed6 | Ludovic Courtès | Thu Oct 7 07:29:12 2010 +0000 | pkgs/misc/uboot/guruplug-file-systems.patch
1287057233 | 41ff904 | Evgeny Egorochkin | Thu Oct 14 11:53:53 2010 +0000 | pkgs/development/libraries/tnt/default.nix
1287057239 | 0dfc769 | Evgeny Egorochkin | Thu Oct 14 11:53:59 2010 +0000 | pkgs/development/libraries/jama/default.nix
1287057246 | 5a4bc5b | Evgeny Egorochkin | Thu Oct 14 11:54:06 2010 +0000 | pkgs/development/libraries/urt/gentoo-config
1287057246 | 5a4bc5b | Evgeny Egorochkin | Thu Oct 14 11:54:06 2010 +0000 | pkgs/development/libraries/urt/urt-3.1b-build-fixes.patch
1287057246 | 5a4bc5b | Evgeny Egorochkin | Thu Oct 14 11:54:06 2010 +0000 | pkgs/development/libraries/urt/urt-3.1b-compile-updates.patch
1287057246 | 5a4bc5b | Evgeny Egorochkin | Thu Oct 14 11:54:06 2010 +0000 | pkgs/development/libraries/urt/urt-3.1b-make.patch
1287057246 | 5a4bc5b | Evgeny Egorochkin | Thu Oct 14 11:54:06 2010 +0000 | pkgs/development/libraries/urt/urt-3.1b-rle-fixes.patch
1287057246 | 5a4bc5b | Evgeny Egorochkin | Thu Oct 14 11:54:06 2010 +0000 | pkgs/development/libraries/urt/urt-3.1b-tempfile.patch
1287186201 | fedae83 | Evgeny Egorochkin | Fri Oct 15 23:43:21 2010 +0000 | pkgs/applications/networking/browsers/arora/default.nix
1287475781 | 346dbcd | Ludovic Courtès | Tue Oct 19 08:09:41 2010 +0000 | pkgs/servers/http/myserver/disable-dns-lookup-in-chroot.patch
1288041185 | a95eb06 | Lluís Batlle i Rossell | Mon Oct 25 21:13:05 2010 +0000 | pkgs/development/compilers/ocaml/mips64.patch
1288418444 | cb72dd1 | Russell O'Connor | Sat Oct 30 06:00:44 2010 +0000 | pkgs/games/dwarf-fortress/df_permission
1289843256 | 0460e3f | Peter Simons | Mon Nov 15 17:47:36 2010 +0000 | pkgs/development/libraries/libmhash/default.nix
1290139654 | 9d124b1 | Michael Raskin | Fri Nov 19 04:07:34 2010 +0000 | pkgs/applications/science/geometry/drgeo/struct.patch
1290467765 | 293704a | Michael Raskin | Mon Nov 22 23:16:05 2010 +0000 | pkgs/tools/compression/ncompress/builder.sh
1290891275 | 675f6eb | Karn Kallio | Sat Nov 27 20:54:35 2010 +0000 | pkgs/development/perl-modules/gd-options-passthrough-and-fontconfig.patch
1290938353 | 676562a | Evgeny Egorochkin | Sun Nov 28 09:59:13 2010 +0000 | pkgs/development/libraries/rlog/default.nix
1291061744 | 7f65afe | Russell O'Connor | Mon Nov 29 20:15:44 2010 +0000 | pkgs/tools/networking/wicd/pygtk.patch
1291909204 | ac45747 | Marco Maggesi | Thu Dec 9 15:40:04 2010 +0000 | pkgs/development/tools/ocaml/findlib/ldconf.patch
1292175957 | eaf8b73 | Marco Maggesi | Sun Dec 12 17:45:57 2010 +0000 | pkgs/development/ocaml-modules/camlzip/makefile.patch
1292322093 | f3ec17a | Yury G. Kudryashov | Tue Dec 14 10:21:33 2010 +0000 | pkgs/development/libraries/enchant/default.nix
1292841142 | e7accaf | Marco Maggesi | Mon Dec 20 10:32:22 2010 +0000 | pkgs/development/tools/ocaml/camlp5/META
1292906438 | 9b4c2f5 | Evgeny Egorochkin | Tue Dec 21 04:40:38 2010 +0000 | pkgs/applications/editors/emacs-modes/php/builder.sh
1293104411 | 597ee95 | Eelco Dolstra | Thu Dec 23 11:40:11 2010 +0000 | pkgs/os-specific/linux/procps/linux-ver-init.patch
1293289987 | 801ce7d | Karn Kallio | Sat Dec 25 15:13:07 2010 +0000 | pkgs/development/compilers/clean/chroot-build-support-do-not-rebuild-equal-timestamps.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/applications/science/logic/matita/Makefile.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/applications/science/logic/matita/configure.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/libraries/gtkmathview/gcc-4.3-build-fixes.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/libraries/gtkmathview/gcc-4.4-build-fixes.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/ocaml-modules/camlzip/META
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/ocaml-modules/expat/unittest.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/ocaml-modules/gmetadom/gcc-4.3.dpatch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/ocaml-modules/ulex/0.8/camlp5.patch
1293817735 | 88ec92d | Russell O'Connor | Fri Dec 31 17:48:55 2010 +0000 | pkgs/development/ocaml-modules/ulex/0.8/meta_version.patch
```
