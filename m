From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swig doesn't cross compile
Date: Wed, 28 Nov 2018 09:58:24 +0000
Message-ID: <51171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51171
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
8718 [void@fermat:~/pi]$ sh ./swig.sh
 8719 these derivations will be built:
 8720   /nix/store/qq91schrf4sy2g1qwhfh01xibzqrg04z-swig-3.0.12-armv7l-unknown-linux-gnueabihf.drv
 8721 building '/nix/store/qq91schrf4sy2g1qwhfh01xibzqrg04z-swig-3.0.12-armv7l-unknown-linux-gnueabihf.drv'...
 8722 unpacking sources
 8723 unpacking source archive /nix/store/x93y51rd3smn26nfpjldmk81v20i5496-source
 8724 source root is source
 8725 patching sources
 8726 updateAutotoolsGnuConfigScriptsPhase
 8727 configuring
 8728 + test -d Tools/config
 8729 + aclocal -I Tools/config
 8730 + autoheader
 8731 + automake --add-missing --copy --force-missing
 8732 configure.ac:29: installing 'Tools/config/compile'
 8733 configure.ac:14: installing 'Tools/config/config.guess'
 8734 configure.ac:14: installing 'Tools/config/config.sub'
 8735 configure.ac:15: installing 'Tools/config/install-sh'
 8736 configure.ac:15: installing 'Tools/config/missing'
 8737 Source/Makefile.am: installing 'Tools/config/depcomp'
 8738 configure.ac: installing 'Tools/config/ylwrap'
 8739 + autoconf
 8740 + cd CCache
 8741 + autoreconf
 8742 configure flags: --disable-dependency-tracking --prefix=/nix/store/r1jmlv2m4v3crp2wb8l56lhglz89sazm-swig-3.0.12-armv7l-unknown-linux-gnueabihf --without-tcl --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf
 8743 checking build system type... x86_64-unknown-linux-gnu
 8744 checking host system type... armv7l-unknown-linux-gnueabihf
 8745 checking for a BSD-compatible install... /nix/store/9dajacm6s12cgqkc15zrrqgh26a1pd83-coreutils-8.30/bin/install -c
 8746 checking whether build environment is sane... yes
 8747 checking for armv7l-unknown-linux-gnueabihf-strip... armv7l-unknown-linux-gnueabihf-strip
 8748 checking for a thread-safe mkdir -p... /nix/store/9dajacm6s12cgqkc15zrrqgh26a1pd83-coreutils-8.30/bin/mkdir -p
 8749 checking for gawk... gawk
 8750 checking whether make sets $(MAKE)... yes
 8751 checking whether make supports nested variables... yes
 8752 checking for armv7l-unknown-linux-gnueabihf-gcc... armv7l-unknown-linux-gnueabihf-gcc
 8753 checking whether the C compiler works... yes
 8754 checking for C compiler default output file name... a.out
 8755 checking for suffix of executables...
 8756 checking whether we are cross compiling... yes
 8757 checking for suffix of object files... o
 8758 checking whether we are using the GNU C compiler... yes
 8759 checking whether armv7l-unknown-linux-gnueabihf-gcc accepts -g... yes
 8760 checking for armv7l-unknown-linux-gnueabihf-gcc option to accept ISO C89... none needed
 8761 checking whether armv7l-unknown-linux-gnueabihf-gcc understands -c and -o together... yes
 8762 checking whether make supports the include directive... yes (GNU style)
 8763 checking dependency style of armv7l-unknown-linux-gnueabihf-gcc... none
 8764 checking whether we are using the GNU C++ compiler... yes
 8765 checking whether armv7l-unknown-linux-gnueabihf-g++ accepts -g... yes
 8766 checking dependency style of armv7l-unknown-linux-gnueabihf-g++... none
 8767 checking maximum warning verbosity option... -Wall -W -ansi -pedantic for C++ -Wall -W -ansi -pedantic for C
 8768 checking how to run the C preprocessor... armv7l-unknown-linux-gnueabihf-gcc -E
 8769 checking for grep that handles long lines and -e... /nix/store/0151vanc3gqghnkq7kskqpj180z19xnx-gnugrep-3.1/bin/grep
 8770 checking for egrep... /nix/store/0151vanc3gqghnkq7kskqpj180z19xnx-gnugrep-3.1/bin/grep -E
 8771 checking for ANSI C header files... yes
 8772 checking for popen... yes
 8773 checking whether to enable PCRE support... yes
 8774 checking whether to use local PCRE... no
 8775 checking for a sed that does not truncate output... /nix/store/bsva73kk169ma94abpknbszxzizdgp16-gnused-4.5/bin/sed
 8776 checking for pcre-config... no
 8777 configure: error: in `/build/source':
 8778 configure: error:
 8779         Cannot find pcre-config script from PCRE (Perl Compatible Regular Expressions)
 8780         library package. This dependency is needed for configure to complete,
 8781         Either:
 8782         - Install the PCRE developer package on your system (preferred approach).
 8783         - Download the PCRE source tarball, build and install on your system
 8784           as you would for any package built from source distribution.
 8785         - Use the Tools/pcre-build.sh script to build PCRE just for SWIG to statically
 8786           link against. Run 'Tools/pcre-build.sh --help' for instructions.
 8787           (quite easy and does not require privileges to install PCRE on your system)
 8788         - Use configure --without-pcre to disable regular expressions support in SWIG
 8789           (not recommended).
 8790 See `config.log' for more details
 8791 builder for '/nix/store/qq91schrf4sy2g1qwhfh01xibzqrg04z-swig-3.0.12-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
 8792 error: build of '/nix/store/qq91schrf4sy2g1qwhfh01xibzqrg04z-swig-3.0.12-armv7l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
  9996 [void@fermat:~/pi]$ cat ./swig.sh
  9997 #!/bin/sh
  9998 nix-build -I nixpkgs=/home/void/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.swig ' --show-trace

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51171
