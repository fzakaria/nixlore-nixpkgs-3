From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fails to compile readline 6.3 on nixos-unstable
Date: Tue, 31 Oct 2017 05:07:25 +0000
Message-ID: <31022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31022
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
 nix-shell -A mptcpanalyzer ~/nixpkgs                                                                    ~/mptcpanalyzer
warning: dumping very large path (> 256 MiB); this may run out of memory
bash: - http://nixpaste.lbr.uno: No such file or directory
Obtaining file:///home/teto/mptcpanalyzer
Requirement already satisfied: stevedore in /nix/store/damcwc5pg6n9ys5nxa1vczx7fhzff0d3-python3.6-stevedore-1.25.0/lib/python3.6/site-packages (from mptcpanalyzer==0.2)
Requirement already satisfied: matplotlib in /nix/store/jiivxphybgigzakx545xnpakwpygd1dx-python3.6-matplotlib-2.0.2/lib/python3.6/site-packages (from mptcpanalyzer==0.2)
Requirement already satisfied: pandas>=0.17.1 in /nix/store/dfilv489lwhkxkdpxsx4j4bs0qi2gs3s-python3.6-pandas-0.21.0/lib/python3.6/site-packages (from mptcpanalyzer==0.2)
Requirement already satisfied: cmd2 in /nix/store/nh57zh3scgmks6lrsxrgr20658i09fnf-python3.6-cmd2-0.7.7/lib/python3.6/site-packages (from mptcpanalyzer==0.2)
Collecting gnureadline (from mptcpanalyzer==0.2)
  Downloading gnureadline-6.3.8.tar.gz (2.5MB)
    100% |████████████████████████████████| 2.5MB 671kB/s 
Requirement already satisfied: six>=1.9.0 in /nix/store/0lwyyax6y7s45kkdj4g71a5dbcr5pk4y-python3.6-six-1.10.0/lib/python3.6/site-packages (from stevedore->mptcpanalyzer==0.2)
Requirement already satisfied: pbr!=2.1.0,>=2.0.0 in /nix/store/3jrp3j3b0gi8x150f2mij3w6kr782h26-python3.6-pbr-3.1.1/lib/python3.6/site-packages (from stevedore->mptcpanalyzer==0.2)
Requirement already satisfied: numpy>=1.7.1 in /nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2)
Requirement already satisfied: pytz in /nix/store/bvz8ag0chwi56dy97jpnhbfrqj4zbd14-python3.6-pytz-2017.2/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2)
Requirement already satisfied: cycler>=0.10 in /nix/store/p1fbqr1hgv5qscpjzas9jnjfmm8qby4n-python3.6-cycler-0.10.0/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2)
Requirement already satisfied: pyparsing!=2.0.4,!=2.1.2,!=2.1.6,>=1.5.6 in /nix/store/gv7jh0fxn12x83zxmnqs8hm9gxq76lxn-python3.6-pyparsing-2.2.0/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2)
Requirement already satisfied: python-dateutil in /nix/store/82nxvmn7f3zr6n0nq92rb66j3v90108f-python3.6-python-dateutil-2.6.1/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2)
Requirement already satisfied: pyperclip in /nix/store/mwj3xsyzqhawhjl4dz1l232vj5w3v58d-python3.6-pyperclip-1.5.27/lib/python3.6/site-packages (from cmd2->mptcpanalyzer==0.2)
Building wheels for collected packages: gnureadline
  Running setup.py bdist_wheel for gnureadline ... error
  Complete output from command /nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/bin/python3.6m -u -c "import setuptools, tokenize;__file__='/run/user/1000/pip-build-q3yu8gua/gnureadline/setup.py';f=getattr(tokenize, 'open', open)(__file__);code=f.read().replace('\r\n', '\n');f.close();exec(compile(code, __file__, 'exec'))" bdist_wheel -d /run/user/1000/tmpzun_z0ubpip-wheel- --python-tag cp36:
  
  ============ Building the readline library ============
  
  readline-6.3/
  readline-6.3/doc/
  readline-6.3/doc/Makefile.in
  readline-6.3/doc/texinfo.tex
  readline-6.3/doc/version.texi
  readline-6.3/doc/fdl.texi
  readline-6.3/doc/rlman.texi
  readline-6.3/doc/rltech.texi
  readline-6.3/doc/rluser.texi
  readline-6.3/doc/rluserman.texi
  readline-6.3/doc/history.texi
  readline-6.3/doc/hstech.texi
  readline-6.3/doc/hsuser.texi
  readline-6.3/doc/readline.3
  readline-6.3/doc/history.3
  readline-6.3/doc/texi2dvi
  readline-6.3/doc/texi2html
  readline-6.3/doc/readline.ps
  readline-6.3/doc/history.ps
  readline-6.3/doc/rluserman.ps
  readline-6.3/doc/readline.dvi
  readline-6.3/doc/history.dvi
  readline-6.3/doc/rluserman.dvi
  readline-6.3/doc/readline.info
  readline-6.3/doc/history.info
  readline-6.3/doc/rluserman.info
  readline-6.3/doc/readline.html
  readline-6.3/doc/history.html
  readline-6.3/doc/rluserman.html
  readline-6.3/doc/readline.0
  readline-6.3/doc/history.0
  readline-6.3/doc/readline_3.ps
  readline-6.3/doc/history_3.ps
  readline-6.3/doc/history.pdf
  readline-6.3/doc/readline.pdf
  readline-6.3/doc/rluserman.pdf
  readline-6.3/examples/
  readline-6.3/examples/autoconf/
  readline-6.3/examples/autoconf/BASH_CHECK_LIB_TERMCAP
  readline-6.3/examples/autoconf/RL_LIB_READLINE_VERSION
  readline-6.3/examples/autoconf/wi_LIB_READLINE
  readline-6.3/examples/rlfe/
  readline-6.3/examples/rlfe/ChangeLog
  readline-6.3/examples/rlfe/Makefile.in
  readline-6.3/examples/rlfe/README
  readline-6.3/examples/rlfe/config.h.in
  readline-6.3/examples/rlfe/configure
  readline-6.3/examples/rlfe/configure.in
  readline-6.3/examples/rlfe/extern.h
  readline-6.3/examples/rlfe/os.h
  readline-6.3/examples/rlfe/pty.c
  readline-6.3/examples/rlfe/rlfe.c
  readline-6.3/examples/rlfe/screen.h
  readline-6.3/examples/Makefile.in
  readline-6.3/examples/excallback.c
  readline-6.3/examples/fileman.c
  readline-6.3/examples/manexamp.c
  readline-6.3/examples/readlinebuf.h
  readline-6.3/examples/rl-fgets.c
  readline-6.3/examples/rlcat.c
  readline-6.3/examples/rlevent.c
  readline-6.3/examples/rltest.c
  readline-6.3/examples/rl-callbacktest.c
  readline-6.3/examples/rl.c
  readline-6.3/examples/rlptytest.c
  readline-6.3/examples/rlversion.c
  readline-6.3/examples/histexamp.c
  readline-6.3/examples/hist_erasedups.c
  readline-6.3/examples/hist_purgecmd.c
  readline-6.3/examples/Inputrc
  readline-6.3/examples/rlwrap-0.30.tar.gz
  readline-6.3/support/
  readline-6.3/support/config.guess
  readline-6.3/support/config.rpath
  readline-6.3/support/config.sub
  readline-6.3/support/install.sh
  readline-6.3/support/mkdirs
  readline-6.3/support/mkdist
  readline-6.3/support/mkinstalldirs
  readline-6.3/support/shobj-conf
  readline-6.3/support/shlib-install
  readline-6.3/support/wcwidth.c
  readline-6.3/shlib/
  readline-6.3/shlib/Makefile.in
  readline-6.3/COPYING
  readline-6.3/README
  readline-6.3/MANIFEST
  readline-6.3/INSTALL
  readline-6.3/CHANGELOG
  readline-6.3/CHANGES
  readline-6.3/NEWS
  readline-6.3/USAGE
  readline-6.3/aclocal.m4
  readline-6.3/config.h.in
  readline-6.3/configure
  readline-6.3/configure.ac
  readline-6.3/Makefile.in
  readline-6.3/ansi_stdlib.h
  readline-6.3/chardefs.h
  readline-6.3/colors.h
  readline-6.3/history.h
  readline-6.3/histlib.h
  readline-6.3/keymaps.h
  readline-6.3/parse-colors.h
  readline-6.3/rlconf.h
  readline-6.3/posixdir.h
  readline-6.3/posixjmp.h
  readline-6.3/posixselect.h
  readline-6.3/posixstat.h
  readline-6.3/readline.h
  readline-6.3/rldefs.h
  readline-6.3/rlmbutil.h
  readline-6.3/rlprivate.h
  readline-6.3/rlshell.h
  readline-6.3/rlstdc.h
  readline-6.3/rltty.h
  readline-6.3/rltypedefs.h
  readline-6.3/rlwinsize.h
  readline-6.3/tcap.h
  readline-6.3/tilde.h
  readline-6.3/xmalloc.h
  readline-6.3/bind.c
  readline-6.3/callback.c
  readline-6.3/colors.c
  readline-6.3/compat.c
  readline-6.3/complete.c
  readline-6.3/display.c
  readline-6.3/emacs_keymap.c
  readline-6.3/funmap.c
  readline-6.3/input.c
  readline-6.3/isearch.c
  readline-6.3/keymaps.c
  readline-6.3/kill.c
  readline-6.3/macro.c
  readline-6.3/mbutil.c
  readline-6.3/misc.c
  readline-6.3/nls.c
  readline-6.3/parens.c
  readline-6.3/parse-colors.c
  readline-6.3/readline.c
  readline-6.3/rltty.c
  readline-6.3/savestring.c
  readline-6.3/search.c
  readline-6.3/shell.c
  readline-6.3/signals.c
  readline-6.3/terminal.c
  readline-6.3/text.c
  readline-6.3/tilde.c
  readline-6.3/undo.c
  readline-6.3/util.c
  readline-6.3/vi_keymap.c
  readline-6.3/vi_mode.c
  readline-6.3/xfree.c
  readline-6.3/xmalloc.c
  readline-6.3/history.c
  readline-6.3/histexpand.c
  readline-6.3/histfile.c
  readline-6.3/histsearch.c
  readline-6.3/patchlevel
  patching file readline.c
  patching file patchlevel
  patching file readline.c
  patching file patchlevel
  patching file util.c
  patching file patchlevel
  patching file display.c
  patching file patchlevel
  patching file rltypedefs.h
  patching file patchlevel
  patching file display.c
  patching file patchlevel
  patching file input.c
  patching file patchlevel
  patching file misc.c
  patching file patchlevel
  checking build system type... x86_64-unknown-linux-gnu
  checking host system type... x86_64-unknown-linux-gnu
  
  Beginning configuration for readline-6.3 for x86_64-unknown-linux-gnu
  
  checking whether make sets $(MAKE)... yes
  checking for gcc... gcc
  checking whether the C compiler works... yes
  checking for C compiler default output file name... a.out
  checking for suffix of executables...
  checking whether we are cross compiling... no
  checking for suffix of object files... o
  checking whether we are using the GNU C compiler... yes
  checking whether gcc accepts -g... yes
  checking for gcc option to accept ISO C89... none needed
  checking how to run the C preprocessor... gcc -E
  checking for grep that handles long lines and -e... /nix/store/sdz6f70558njbvv005a5acp8wz1jq7xi-gnugrep-3.1/bin/grep
  checking for egrep... /nix/store/sdz6f70558njbvv005a5acp8wz1jq7xi-gnugrep-3.1/bin/grep -E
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
  checking minix/config.h usability... no
  checking minix/config.h presence... no
  checking for minix/config.h... no
  checking whether it is safe to define __EXTENSIONS__... yes
  checking whether gcc needs -traditional... no
  checking for a BSD-compatible install... /nix/store/8qh2yq93x7ijvkvrf9gi0jhxr8jwh341-coreutils-8.28/bin/install -c
  checking for ar... ar
  checking for ranlib... ranlib
  checking for an ANSI C-conforming const... yes
  checking for function prototypes... yes
  checking whether char is unsigned... no
  checking for working volatile... yes
  checking return type of signal handlers... void
  checking for size_t... yes
  checking for ssize_t... yes
  checking for ANSI C header files... (cached) yes
  checking whether stat file-mode macros are broken... no
  checking for dirent.h that defines DIR... yes
  checking for library containing opendir... none required
  checking for fcntl... yes
  checking for kill... yes
  checking for lstat... yes
  checking for memmove... yes
  checking for putenv... yes
  checking for select... yes
  checking for setenv... yes
  checking for setlocale... yes
  checking for strcasecmp... yes
  checking for strpbrk... yes
  checking for tcgetattr... yes
  checking for vsnprintf... yes
  checking for isascii... yes
  checking for isxdigit... yes
  checking for getpwent... yes
  checking for getpwnam... yes
  checking for getpwuid... yes
  checking for working strcoll... yes
  checking fcntl.h usability... yes
  checking fcntl.h presence... yes
  checking for fcntl.h... yes
  checking for unistd.h... (cached) yes
  checking for stdlib.h... (cached) yes
  checking varargs.h usability... no
  checking varargs.h presence... no
  checking for varargs.h... no
  checking stdarg.h usability... yes
  checking stdarg.h presence... yes
  checking for stdarg.h... yes
  checking stdbool.h usability... yes
  checking stdbool.h presence... yes
  checking for stdbool.h... yes
  checking for string.h... (cached) yes
  checking for strings.h... (cached) yes
  checking limits.h usability... yes
  checking limits.h presence... yes
  checking for limits.h... yes
  checking locale.h usability... yes
  checking locale.h presence... yes
  checking for locale.h... yes
  checking pwd.h usability... yes
  checking pwd.h presence... yes
  checking for pwd.h... yes
  checking for memory.h... (cached) yes
  checking termcap.h usability... no
  checking termcap.h presence... no
  checking for termcap.h... no
  checking termios.h usability... yes
  checking termios.h presence... yes
  checking for termios.h... yes
  checking termio.h usability... yes
  checking termio.h presence... yes
  checking for termio.h... yes
  checking sys/pte.h usability... no
  checking sys/pte.h presence... no
  checking for sys/pte.h... no
  checking sys/stream.h usability... no
  checking sys/stream.h presence... no
  checking for sys/stream.h... no
  checking sys/select.h usability... yes
  checking sys/select.h presence... yes
  checking for sys/select.h... yes
  checking sys/file.h usability... yes
  checking sys/file.h presence... yes
  checking for sys/file.h... yes
  checking for sys/ptem.h... no
  checking for special C compiler options needed for large files... no
  checking for _FILE_OFFSET_BITS value needed for large files... no
  checking for type of signal functions... posix
  checking if signal handlers must be reinstalled when invoked... no
  checking for presence of POSIX-style sigsetjmp/siglongjmp... present
  checking for lstat... yes
  checking whether or not strcoll and strcmp differ... no
  checking whether the ctype macros accept non-ascii characters... yes
  checking whether getpw functions are declared in pwd.h... yes
  checking whether termios.h defines TIOCGWINSZ... no
  checking whether sys/ioctl.h defines TIOCGWINSZ... yes
  checking for sig_atomic_t in signal.h... yes
  checking whether signal handlers are of type void... yes
  checking for TIOCSTAT in sys/ioctl.h... no
  checking for FIONREAD in sys/ioctl.h... yes
  checking for speed_t in sys/types.h... no
  checking for struct winsize in sys/ioctl.h and termios.h... sys/ioctl.h
  checking for struct dirent.d_ino... yes
  checking for struct dirent.d_fileno... yes
  checking whether AUDIT_USER_TTY is declared... yes
  checking for tgetent... no
  checking for tgetent in -ltermcap... no
  checking for tgetent in -ltinfo... no
  checking for tgetent in -lcurses... no
  checking for tgetent in -lncurses... no
  checking which library has the termcap functions... using gnutermcap
  checking wctype.h usability... yes
  checking wctype.h presence... yes
  checking for wctype.h... yes
  checking wchar.h usability... yes
  checking wchar.h presence... yes
  checking for wchar.h... yes
  checking langinfo.h usability... yes
  checking langinfo.h presence... yes
  checking for langinfo.h... yes
  checking for mbrlen... yes
  checking for mbscasecmp... no
  checking for mbscmp... no
  checking for mbsnrtowcs... yes
  checking for mbsrtowcs... yes
  checking for mbschr... no
  checking for wcrtomb... yes
  checking for wcscoll... yes
  checking for wcsdup... yes
  checking for wcwidth... yes
  checking for wctype... yes
  checking for wcswidth... yes
  checking whether mbrtowc and mbstate_t are properly declared... yes
  checking for iswlower... yes
  checking for iswupper... yes
  checking for towlower... yes
  checking for towupper... yes
  checking for iswctype... yes
  checking for nl_langinfo and CODESET... yes
  checking for wchar_t in wchar.h... yes
  checking for wctype_t in wctype.h... yes
  checking for wint_t in wctype.h... yes
  checking for wcwidth broken with unicode combining characters...
  checking configuration for building shared libraries... supported
  configure: creating ./config.status
  config.status: creating Makefile
  config.status: creating doc/Makefile
  config.status: creating examples/Makefile
  config.status: creating shlib/Makefile
  config.status: creating config.h
  config.status: executing default commands
  rm -f readline.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O readline.c
  rm -f vi_mode.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O vi_mode.c
  rm -f funmap.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O funmap.c
  rm -f keymaps.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O keymaps.c
  rm -f parens.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O parens.c
  rm -f search.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O search.c
  rm -f rltty.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O rltty.c
  rm -f complete.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O complete.c
  In file included from complete.c:62:0:
  complete.c: Dans la fonction « fnwidth »:
  rlmbutil.h:132:23: attention : implicit declaration of function « wcwidth » [-Wimplicit-function-declaration]
   #  define WCWIDTH(wc) wcwidth(wc)
                         ^
  complete.c:746:12: note : in expansion of macro « WCWIDTH »
          w = WCWIDTH (wc);
              ^~~~~~~
  rm -f bind.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O bind.c
  rm -f isearch.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O isearch.c
  rm -f display.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O display.c
  In file included from display.c:50:0:
  display.c: Dans la fonction « rl_redisplay »:
  rlmbutil.h:132:23: attention : implicit declaration of function « wcwidth » [-Wimplicit-function-declaration]
   #  define WCWIDTH(wc) wcwidth(wc)
                         ^
  display.c:804:15: note : in expansion of macro « WCWIDTH »
          temp = WCWIDTH (wc);
                 ^~~~~~~
  rm -f signals.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O signals.c
  rm -f util.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O util.c
  rm -f kill.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O kill.c
  rm -f undo.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O undo.c
  rm -f macro.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O macro.c
  rm -f input.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O input.c
  rm -f callback.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O callback.c
  rm -f terminal.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O terminal.c
  rm -f text.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O text.c
  rm -f nls.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O nls.c
  rm -f misc.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O misc.c
  rm -f history.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O history.c
  rm -f histexpand.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O histexpand.c
  rm -f histfile.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O histfile.c
  rm -f histsearch.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O histsearch.c
  rm -f shell.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O shell.c
  rm -f mbutil.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O mbutil.c
  In file included from mbutil.c:47:0:
  mbutil.c: Dans la fonction « _rl_find_next_mbchar_internal »:
  rlmbutil.h:132:23: attention : implicit declaration of function « wcwidth » [-Wimplicit-function-declaration]
   #  define WCWIDTH(wc) wcwidth(wc)
                         ^
  mbutil.c:125:12: note : in expansion of macro « WCWIDTH »
          if (WCWIDTH (wc) == 0)
              ^~~~~~~
  rm -f tilde.o
  gcc -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O -DREADLINE_LIBRARY -c ./tilde.c
  rm -f colors.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O colors.c
  rm -f parse-colors.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O parse-colors.c
  rm -f xmalloc.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O xmalloc.c
  rm -f xfree.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O xfree.c
  rm -f compat.o
  gcc -c -DHAVE_CONFIG_H   -DNEED_EXTERN_PC -fPIC -I. -I. -DRL_LIBRARY_VERSION='"6.3"' -g -O compat.c
  rm -f libreadline.a
  ar cr libreadline.a readline.o vi_mode.o funmap.o keymaps.o parens.o search.o rltty.o complete.o bind.o isearch.o display.o signals.o util.o kill.o undo.o macro.o input.o callback.o terminal.o text.o nls.o misc.o history.o histexpand.o histfile.o histsearch.o shell.o mbutil.o tilde.o colors.o parse-colors.o xmalloc.o xfree.o compat.o
  test -n "ranlib" && ranlib libreadline.a
  rm -f libhistory.a
  ar cr libhistory.a history.o histexpand.o histfile.o histsearch.o shell.o mbutil.o xmalloc.o xfree.o
  test -n "ranlib" && ranlib libhistory.a
  
  ============ Building the readline extension module ============
  
  running bdist_wheel
  running build
  running build_py
  creating build
  creating build/lib.linux-x86_64-3.6
  copying readline.py -> build/lib.linux-x86_64-3.6
  running egg_info
  writing gnureadline.egg-info/PKG-INFO
  writing dependency_links to gnureadline.egg-info/dependency_links.txt
  writing top-level names to gnureadline.egg-info/top_level.txt
  reading manifest file 'gnureadline.egg-info/SOURCES.txt'
  reading manifest template 'MANIFEST.in'
  writing manifest file 'gnureadline.egg-info/SOURCES.txt'
  running build_ext
  building 'gnureadline' extension
  creating build/temp.linux-x86_64-3.6
  creating build/temp.linux-x86_64-3.6/Modules
  creating build/temp.linux-x86_64-3.6/Modules/3.x
  gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DHAVE_RL_APPEND_HISTORY -DHAVE_RL_CALLBACK -DHAVE_RL_CATCH_SIGNAL -DHAVE_RL_COMPLETION_APPEND_CHARACTER -DHAVE_RL_COMPLETION_DISPLAY_MATCHES_HOOK -DHAVE_RL_COMPLETION_MATCHES -DHAVE_RL_COMPLETION_SUPPRESS_APPEND -DHAVE_RL_PRE_INPUT_HOOK -I. -I/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/include/python3.6m -c Modules/3.x/readline.c -o build/temp.linux-x86_64-3.6/Modules/3.x/readline.o
  In file included from ./readline/readline.h:36:0,
                   from Modules/3.x/readline.c:32:
  ./readline/rltypedefs.h:35:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
   typedef int Function () __attribute__ ((deprecated));
   ^~~~~~~
  ./readline/rltypedefs.h:36:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
   typedef void VFunction () __attribute__ ((deprecated));
   ^~~~~~~
  ./readline/rltypedefs.h:37:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
   typedef char *CPFunction () __attribute__ ((deprecated));
   ^~~~~~~
  ./readline/rltypedefs.h:38:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
   typedef char **CPPFunction () __attribute__ ((deprecated));
   ^~~~~~~
  In file included from Modules/3.x/readline.c:32:0:
  ./readline/readline.h:385:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
   extern int rl_message ();
   ^~~~~~
  gcc -pthread -shared build/temp.linux-x86_64-3.6/Modules/3.x/readline.o readline/libreadline.a readline/libhistory.a -L/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib -lncurses -lpython3.6m -o build/lib.linux-x86_64-3.6/gnureadline.cpython-36m-x86_64-linux-gnu.so
  /nix/store/9i5bj3c48vrdb4m4khbhaipvhy3m0bh0-binutils-2.28.1/bin/ld : ne peut trouver -lncurses
  collect2: erreur : ld a retourné 1 code d'état d'exécution
  error: command 'gcc' failed with exit status 1
  
  ----------------------------------------
  Failed building wheel for gnureadline
  Running setup.py clean for gnureadline
Failed to build gnureadline
Installing collected packages: gnureadline, mptcpanalyzer
  Running setup.py install for gnureadline ... error
    Complete output from command /nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/bin/python3.6m -u -c "import setuptools, tokenize;__file__='/run/user/1000/pip-build-q3yu8gua/gnureadline/setup.py';f=getattr(tokenize, 'open', open)(__file__);code=f.read().replace('\r\n', '\n');f.close();exec(compile(code, __file__, 'exec'))" install --record /run/user/1000/pip-lpcl1vrj-record/install-record.txt --single-version-externally-managed --prefix /run/user/1000/tmp.zdZVCNuLbB --compile:
    running install
    running build
    running build_py
    creating build
    creating build/lib.linux-x86_64-3.6
    copying readline.py -> build/lib.linux-x86_64-3.6
    running egg_info
    writing gnureadline.egg-info/PKG-INFO
    writing dependency_links to gnureadline.egg-info/dependency_links.txt
    writing top-level names to gnureadline.egg-info/top_level.txt
    reading manifest file 'gnureadline.egg-info/SOURCES.txt'
    reading manifest template 'MANIFEST.in'
    writing manifest file 'gnureadline.egg-info/SOURCES.txt'
    running build_ext
    building 'gnureadline' extension
    creating build/temp.linux-x86_64-3.6
    creating build/temp.linux-x86_64-3.6/Modules
    creating build/temp.linux-x86_64-3.6/Modules/3.x
    gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DHAVE_RL_APPEND_HISTORY -DHAVE_RL_CALLBACK -DHAVE_RL_CATCH_SIGNAL -DHAVE_RL_COMPLETION_APPEND_CHARACTER -DHAVE_RL_COMPLETION_DISPLAY_MATCHES_HOOK -DHAVE_RL_COMPLETION_MATCHES -DHAVE_RL_COMPLETION_SUPPRESS_APPEND -DHAVE_RL_PRE_INPUT_HOOK -I. -I/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/include/python3.6m -c Modules/3.x/readline.c -o build/temp.linux-x86_64-3.6/Modules/3.x/readline.o
    In file included from ./readline/readline.h:36:0,
                     from Modules/3.x/readline.c:32:
    ./readline/rltypedefs.h:35:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
     typedef int Function () __attribute__ ((deprecated));
     ^~~~~~~
    ./readline/rltypedefs.h:36:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
     typedef void VFunction () __attribute__ ((deprecated));
     ^~~~~~~
    ./readline/rltypedefs.h:37:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
     typedef char *CPFunction () __attribute__ ((deprecated));
     ^~~~~~~
    ./readline/rltypedefs.h:38:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
     typedef char **CPPFunction () __attribute__ ((deprecated));
     ^~~~~~~
    In file included from Modules/3.x/readline.c:32:0:
    ./readline/readline.h:385:1: attention : function declaration isn »t a prototype [-Wstrict-prototypes]
     extern int rl_message ();
     ^~~~~~
    gcc -pthread -shared build/temp.linux-x86_64-3.6/Modules/3.x/readline.o readline/libreadline.a readline/libhistory.a -L/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib -lncurses -lpython3.6m -o build/lib.linux-x86_64-3.6/gnureadline.cpython-36m-x86_64-linux-gnu.so
    /nix/store/9i5bj3c48vrdb4m4khbhaipvhy3m0bh0-binutils-2.28.1/bin/ld : ne peut trouver -lncurses
    collect2: erreur : ld a retourné 1 code d'état d'exécution
    error: command 'gcc' failed with exit status 1
    
    ----------------------------------------
Command "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/bin/python3.6m -u -c "import setuptools, tokenize;__file__='/run/user/1000/pip-build-q3yu8gua/gnureadline/setup.py';f=getattr(tokenize, 'open', open)(__file__);code=f.read().replace('\r\n', '\n');f.close();exec(compile(code, __file__, 'exec'))" install --record /run/user/1000/pip-lpcl1vrj-record/install-record.txt --single-version-externally-managed --prefix /run/user/1000/tmp.zdZVCNuLbB --compile" failed with error code 1 in /run/user/1000/pip-build-q3yu8gua/gnureadline/


```


### Steps to reproduce
I tried to reproduce but that was the result :'(
```
nix-shell -p python3Packages.gnureadline                                                                                                                                                                                                               ~/home-manager
these paths will be fetched (0.11 MiB download, 0.36 MiB unpacked):
  /nix/store/8mys7p3vnxpazhi7amkhnjgxwz9w0l3j-python3.6-gnureadline-6.3.3
fetching path ‘/nix/store/8mys7p3vnxpazhi7amkhnjgxwz9w0l3j-python3.6-gnureadline-6.3.3’...

*** Downloading ‘https://cache.nixos.org/nar/0xd1ibsb5kd4v9f7sbjgin3d616qsjkpfmqb2jrkf26mx9hmn4mk.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8mys7p3vnxpazhi7amkhnjgxwz9w0l3j-python3.6-gnureadline-6.3.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  111k  100  111k    0     0   111k      0  0:00:01 --:--:--  0:00:01  115k

bash: - http://nixpaste.lbr.uno: No such file or directory

[nix-shell:~/home-manager]$ ls
CONTRIBUTING.md  default.nix  home-manager  LICENSE  modules  overlay.nix  README.md  Session.vim  tags

[nix-shell:~/home-manager]$ python3
Python 3.6.2 (default, Jul 17 2017, 03:45:41) 
[GCC 6.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import gnureadline
*** Error in `python3': free(): invalid pointer: 0x00007fd0fa3ce318 ***
======= Backtrace: =========
/nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/libc.so.6(+0x711e6)[0x7fd0f8a1e1e6]
/nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/libc.so.6(+0x775c6)[0x7fd0f8a245c6]
/nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/libc.so.6(+0x77dce)[0x7fd0f8a24dce]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(PyOS_Readline+0xec)[0x7fd0f9da40dc]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(+0x6590f)[0x7fd0f9da590f]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(+0x66698)[0x7fd0f9da6698]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(PyTokenizer_Get+0x9)[0x7fd0f9da7499]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(+0x64269)[0x7fd0f9da4269]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(PyParser_ASTFromFileObject+0xa3)[0x7fd0f9e94a13]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(PyRun_InteractiveOneObject+0x131)[0x7fd0f9e94c51]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(PyRun_InteractiveLoopFlags+0x6e)[0x7fd0f9e94f8e]
/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/libpython3.6m.so.1.0(PyRun_AnyFileExFlags+0x3e

```

## Technical details

nixos-version=18.03.git.e9ccbfd (Impala) basically nixos-unstable
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.e9ccbfd762"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31022
