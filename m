From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra fails to build on release-17.03
Date: Sun, 30 Apr 2017 11:11:36 +0000
Message-ID: <25340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25340
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I get the following error when building hydra on `release-17.03`. The nixUnstable upgrade is causing this: https://github.com/NixOS/nixpkgs/commit/ff22e6979d7ee758a8da1d807a9bc8e9561b2131.
```
<5>building path(s) ‘/nix/store/7ygjdq3hjdybg576vfykiq5pzjqskvdg-hydra-2017-03-21’
initPhase
unpacking sources
unpacking source archive /nix/store/0yzvr6n18da3c3xfvll8yj5b060hla3a-hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src
source root is hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src
fatal: Not a git repository (or any of the parent directories): .git
patching sources
configuring
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: creating directory config
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
libtoolize: and rerunning libtoolize and aclocal.
libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
autoreconf: running: /nix/store/8cchbas831hkcx45zwj418s7089lhndy-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/8cchbas831hkcx45zwj418s7089lhndy-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
Unescaped left brace in regex is deprecated, passed through in regex; marked by <-- HERE in m/\${ <-- HERE ([^ \t=:+{}]+)}/ at /nix/store/8787is1zizxs8pf1m3zcpd8lr3753sr4-automake-1.15/bin/automake line 3936.
configure.ac:8: installing 'config/compile'
configure.ac:11: installing 'config/config.guess'
configure.ac:11: installing 'config/config.sub'
configure.ac:4: installing 'config/install-sh'
configure.ac:4: installing 'config/missing'
src/hydra-eval-jobs/Makefile.am: installing 'config/depcomp'
autoreconf: Leaving directory `.'
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/7ygjdq3hjdybg576vfykiq5pzjqskvdg-hydra-2017-03-21 --with-docbook-xsl=/nix/store/qvjrg3yxb304c026rcfkjwn6ricjsg6f-docbook-xsl-1.79.1/xml/xsl/docbook 
checking for a BSD-compatible install... /nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of gcc... none
checking whether ln -s works... yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/2nzkvn5b9jxdj75mgw6cdvpl6438sdqw-gnused-4.4/bin/sed
checking for grep that handles long lines and -e... /nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/bin/grep
checking for egrep... /nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/bin/grep -E
checking for fgrep... /nix/store/3r21p23hmbzj1ykv2wllqr14k1b0cdmx-gnugrep-3.0/bin/grep -F
checking for ld used by gcc... /nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld
checking if the linker (/nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... /nix/store/iz98xp5p48jayn034wq89y30plpx5xns-binutils-2.27/bin/nm -B
checking the name lister (/nix/store/iz98xp5p48jayn034wq89y30plpx5xns-binutils-2.27/bin/nm -B) interface... BSD nm
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for /nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking for ar... ar
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/iz98xp5p48jayn034wq89y30plpx5xns-binutils-2.27/bin/nm -B output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/dd
checking how to truncate binary pipes... /nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/dd bs=4096 count=1
./configure: line 6896: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (/nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... /nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld
checking if the linker (/nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld) is GNU ld... yes
checking whether the g++ linker (/nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (/nix/store/iggswgzqmpj1wvizb3rdkav3rv3nnqr9-gcc-wrapper-6.3.0/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether we are using the GNU C++ compiler... (cached) yes
checking whether g++ accepts -g... (cached) yes
checking dependency style of g++... (cached) none
checking for xsltproc... /nix/store/bjwgfc5rqca484g6mxqfp3vr0vjgfids-libxslt-1.1.29-bin/bin/xsltproc
checking for perl... /nix/store/nsa311yg8h93wfaacjk16c96a98bs09f-perl-5.22.3/bin/perl
checking for nix-store... /nix/store/iy3prcphshnrnl2cnhdl36gxdi61brcn-hydra-perl-deps/bin/nix-store
checking whether /nix/store/iy3prcphshnrnl2cnhdl36gxdi61brcn-hydra-perl-deps/bin/nix-store is recent enough... yes
checking for pkg-config... /nix/store/q2djjbafrmarpv3iqc6scqnsxrdlqxvb-pkg-config-0.29/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for NIX... yes
checking for GUILE... yes
checking for guile... /nix/store/qs1sy6gr4mxlf2xdq8c71a2nndgvzxrl-guile-2.0.13/bin/guile
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating doc/manual/Makefile
config.status: creating src/Makefile
config.status: creating src/hydra-evaluator/Makefile
config.status: creating src/hydra-eval-jobs/Makefile
config.status: creating src/hydra-queue-runner/Makefile
config.status: creating src/sql/Makefile
config.status: creating src/ttf/Makefile
config.status: creating src/lib/Makefile
config.status: creating src/root/Makefile
config.status: creating src/script/Makefile
config.status: creating src/script/hydra-eval-guile-jobs
config.status: creating tests/Makefile
config.status: creating tests/jobs/config.nix
config.status: creating hydra-config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing executable-scripts commands
building
make flags: SHELL=/nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash    
make  all-recursive
make[1]: Entering directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src'
Making all in src
make[2]: Entering directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src'
Making all in hydra-evaluator
make[3]: Entering directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src/hydra-evaluator'
g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h -c -o hydra_evaluator-hydra-evaluator.o `test -f 'hydra-evaluator.cc' || echo './'`hydra-evaluator.cc
/nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash ../../libtool  --tag=CXX   --mode=link g++ -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h   -o hydra-evaluator hydra_evaluator-hydra-evaluator.o -L/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib -L/nix/store/r19x8klfs4yia5hn6hq5gwb9g7pw0fvj-nix-1.12pre5308_2f21d522/lib -lnixmain -lnixexpr -lgc -lnixstore -lnixutil -lnixformat -lpqxx 
libtool: link: g++ -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h -o hydra-evaluator hydra_evaluator-hydra-evaluator.o  -L/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib -L/nix/store/r19x8klfs4yia5hn6hq5gwb9g7pw0fvj-nix-1.12pre5308_2f21d522/lib -lnixmain -lnixexpr /nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib/libgc.so -L/nix/store/qr3rg933czm44hv52vx6jf2s6vlj8pjz-libatomic_ops-7.4.4/lib -lpthread -ldl -lnixstore -lnixutil -lnixformat -lpqxx -Wl,-rpath -Wl,/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib -Wl,-rpath -Wl,/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib
make[3]: Leaving directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src/hydra-evaluator'
Making all in hydra-eval-jobs
make[3]: Entering directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src/hydra-eval-jobs'
g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -g -O2 -std=c++17 -include nix/config.h -c -o hydra-eval-jobs.o hydra-eval-jobs.cc
/nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash ../../libtool  --tag=CXX   --mode=link g++ -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -g -O2 -std=c++17 -include nix/config.h   -o hydra-eval-jobs hydra-eval-jobs.o -L/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib -L/nix/store/r19x8klfs4yia5hn6hq5gwb9g7pw0fvj-nix-1.12pre5308_2f21d522/lib -lnixmain -lnixexpr -lgc -lnixstore -lnixutil -lnixformat 
libtool: link: g++ -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -g -O2 -std=c++17 -include nix/config.h -o hydra-eval-jobs hydra-eval-jobs.o  -L/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib -L/nix/store/r19x8klfs4yia5hn6hq5gwb9g7pw0fvj-nix-1.12pre5308_2f21d522/lib -lnixmain -lnixexpr /nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib/libgc.so -L/nix/store/qr3rg933czm44hv52vx6jf2s6vlj8pjz-libatomic_ops-7.4.4/lib -lpthread -ldl -lnixstore -lnixutil -lnixformat -Wl,-rpath -Wl,/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib -Wl,-rpath -Wl,/nix/store/2jxmv6pj9br8k6jms7y04mlwgb917dqd-boehm-gc-7.6.0/lib
make[3]: Leaving directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src/hydra-eval-jobs'
Making all in hydra-queue-runner
make[3]: Entering directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src/hydra-queue-runner'
g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h -c -o hydra_queue_runner-hydra-queue-runner.o `test -f 'hydra-queue-runner.cc' || echo './'`hydra-queue-runner.cc
g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h -c -o hydra_queue_runner-queue-monitor.o `test -f 'queue-monitor.cc' || echo './'`queue-monitor.cc
g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h -c -o hydra_queue_runner-dispatcher.o `test -f 'dispatcher.cc' || echo './'`dispatcher.cc
hydra-queue-runner.cc: In constructor 'State::State()':
hydra-queue-runner.cc:74:19: error: parse error in template argument list
     : config(std::make_unique<Config>())
                   ^~~~~~~~~~~~~~~~~~~
hydra-queue-runner.cc:74:39: error: no matching function for call to 'make_unique()'
     : config(std::make_unique<Config>())
                                       ^
In file included from /nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/memory:81:0,
                 from /nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/thread:40,
                 from hydra-queue-runner.cc:2:
/nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/bits/unique_ptr.h:790:5: note: candidate: template<class _Tp, class ... _Args> typename std::_MakeUniq<_Tp>::__single_object std::make_unique(_Args&& ...)
     make_unique(_Args&&... __args)
     ^~~~~~~~~~~
/nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/bits/unique_ptr.h:790:5: note:   template argument deduction/substitution failed:
hydra-queue-runner.cc:74:39: error: template argument 1 is invalid
     : config(std::make_unique<Config>())
                                       ^
In file included from /nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/memory:81:0,
                 from /nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/thread:40,
                 from hydra-queue-runner.cc:2:
/nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/bits/unique_ptr.h:796:5: note: candidate: template<class _Tp> typename std::_MakeUniq<_Tp>::__array std::make_unique(std::size_t)
     make_unique(size_t __num)
     ^~~~~~~~~~~
/nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/bits/unique_ptr.h:796:5: note:   template argument deduction/substitution failed:
hydra-queue-runner.cc:74:39: error: template argument 1 is invalid
     : config(std::make_unique<Config>())
                                       ^
In file included from /nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/memory:81:0,
                 from /nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/thread:40,
                 from hydra-queue-runner.cc:2:
/nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/bits/unique_ptr.h:802:5: note: candidate: template<class _Tp, class ... _Args> typename std::_MakeUniq<_Tp>::__invalid_type std::make_unique(_Args&& ...) <deleted>
     make_unique(_Args&&...) = delete;
     ^~~~~~~~~~~
/nix/store/3hnj7bpwndri01vfa8fzrwykf0zk5b8n-gcc-6.3.0/include/c++/6.3.0/bits/unique_ptr.h:802:5: note:   template argument deduction/substitution failed:
hydra-queue-runner.cc:74:39: error: template argument 1 is invalid
     : config(std::make_unique<Config>())
                                       ^
hydra-queue-runner.cc: In member function 'void State::monitorMachinesFile()':
hydra-queue-runner.cc:192:52: error: operands to ?: have different types 'const char [24]' and 'nix::Setting<std::__cxx11::basic_string<char> >'
             (settings.thisSystem == "x86_64-linux" ? "x86_64-linux,i686-linux" : settings.thisSystem)
              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/iylxmx29z2bmkz0qxhc5hvy4aysmv5dj-boehm-gc-7.6.0-dev/include -I/nix/store/824ba6fk9drh0pv38wz5swfyg6jkm4rn-nix-1.12pre5308_2f21d522-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h -c -o hydra_queue_runner-builder.o `test -f 'builder.cc' || echo './'`builder.cc
make[3]: *** [Makefile:467: hydra_queue_runner-hydra-queue-runner.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src/hydra-queue-runner'
make[2]: *** [Makefile:363: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src/src'
make[1]: *** [Makefile:417: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-hydra-2017-03-21.drv-0/hydra-57bc0eaead8c76ffd71ddc49adfacc47bb8a75ac-src'
make: *** [Makefile:347: all] Error 2
build time elapsed:  0m0.152s 0m0.081s 0m29.475s 0m1.508s
<3>builder for ‘/nix/store/by54kx8rwcv3ny81dky4cbknh7nkxxv1-hydra-2017-03-21.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25340
