From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sun, 22 Nov 2015 03:00:10 +0000
Message-ID: <11177.c158703744@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158703744
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my suspicion about the lack of tests before commits seems to hold. I downloaded the 2015_11_22 early morning version of the Nix src from GitHub and the compilation failed.
```
ts2@linux-0fiz:~/Projektid/progremise_infrastruktuur/lemmestega_seonduv/Nix_projektid/kompil/v2015_11_21_Nix$ ./configure --prefix=/home/ts2/inst/nix 
configure: loading site script /usr/share/site/x86_64-unknown-linux-gnu
checking for a sed that does not truncate output... /usr/bin/sed
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking for the canonical Nix system name... x86_64-linux
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for pubsetbuf... yes
checking for chroot... yes
checking for unshare... yes
checking for statvfs... yes
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /usr/bin/grep
checking for egrep... /usr/bin/grep -E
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
checking sched.h usability... yes
checking sched.h presence... yes
checking for sched.h... yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking for sys/mount.h... yes
checking sys/syscall.h usability... yes
checking sys/syscall.h presence... yes
checking for sys/syscall.h... yes
checking for lutimes... yes
checking for sched_setaffinity... yes
checking whether it is possible to create a link to a symlink... yes
checking how to run the C++ preprocessor... clang++ -E
checking locale usability... yes
checking locale presence... yes
checking for locale... yes
checking err.h usability... yes
checking err.h presence... yes
checking for err.h... yes
checking linux/fs.h usability... yes
checking linux/fs.h presence... yes
checking for linux/fs.h... yes
checking for curl... /usr/bin/curl
checking for bash... /bin/bash
checking for patch... /usr/bin/patch
checking for xmllint... /usr/bin/xmllint
checking for xsltproc... /usr/bin/xsltproc
checking for flex... /usr/bin/flex
checking for bison... /usr/bin/bison
checking for perl... /usr/bin/perl
checking for sed... /usr/bin/sed
checking for tar... /bin/tar
checking for bzip2... /usr/bin/bzip2
checking for gzip... /usr/bin/gzip
checking for xz... /usr/bin/xz
checking for dot... /usr/bin/dot
checking for dblatex... /usr/bin/dblatex
checking for pv... /usr/bin/pv
checking whether Perl is recent enough... yes
checking for the Perl installation prefix... ${exec_prefix}/lib64/perl5/site_perl/5.20.1/x86_64-linux-thread-multi
checking for cat... /usr/bin/cat
checking for tr... /usr/bin/tr
checking for openssl... /usr/bin/openssl
checking for pkg-config... /usr/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for OPENSSL... yes
checking for BZ2_bzWriteOpen in -lbz2... yes
checking bzlib.h usability... yes
checking bzlib.h presence... yes
checking for bzlib.h... yes
checking for SQLITE3... yes
checking for LIBCURL... yes
checking for SODIUM... yes
checking for LIBLZMA... yes
checking whether DBD::SQLite works... yes
checking whether WWW::Curl works... yes
checking for otool... no
checking that otool works... not needed
checking whether to build the Perl bindings... yes
checking for setresuid... yes
checking for setreuid... yes
checking for lchown... yes
checking for strsignal... yes
checking for posix_fallocate... yes
checking for nanosleep... yes
checking for sysconf... yes
checking if you have a recent GNU tar... yes
configure: creating ./config.status
config.status: creating config.h
ts2@linux-0fiz:~/Projektid/progremise_infrastruktuur/lemmestega_seonduv/Nix_projektid/kompil/v2015_11_21_Nix$ time nice -n20 make
  GEN    Makefile.config
  GEN    doc/manual/version.txt
  GEN    doc/manual/manual.xmli
  GEN    doc/manual/manual.is-valid
I/O error : Attempt to load network entity http://docbook.org/xml/5.0/rng/docbook.rng
warning: failed to load external entity "http://docbook.org/xml/5.0/rng/docbook.rng"
Relax-NG parser error : xmlRelaxNGParse: could not load http://docbook.org/xml/5.0/rng/docbook.rng
Relax-NG schema http://docbook.org/xml/5.0/rng/docbook.rng failed to compile
-:1: parser error : Document is empty

^
-:1: parser error : Start tag expected, '<' not found

^
doc/manual/local.mk:29: recipe for target 'doc/manual/manual.is-valid' failed
make: *** [doc/manual/manual.is-valid] Error 1

real    0m0.655s
user    0m0.202s
sys 0m0.150s
ts2@linux-0fiz:~/Projektid/progremise_infrastruktuur/lemmestega_seonduv/Nix_projektid/kompil/v2015_11_21_Nix$
```
Within my limited capabilities I might try to help with deliverables, but I can not do anything about the habits of other people. Right now I do not know, if the [GNU Guix](http://www.gnu.org/software/guix/) is any better, but I'll experiment with it. I guess that regardless of the state of the GNU Guix project it still takes some time, till the Nix project people get their social aspects sorted out. It is possible that I have misunderstood something, but I have not noticed that there were a Git repository for "stable" code or, "release candidates" code, something that new developers could download as a WORKING example to learn from and to dig into. I already described the issues with the latest "stable" release, the 1.10, and when I tried out the 1.9, the message on the console was that the 1.9 refuses to work with the latest version of nixpkgs and  the console message contained a recommendation to upgrade to the 1.10.
