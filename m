From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell -p gnustep-make` failed
Date: Mon, 28 Mar 2016 12:42:16 +0000
Message-ID: <14265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14265
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
```
Linux nixos 3.18.26 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
```
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
15.09.1177.f8a795e (Dingo)
```
- Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.10
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"15.09.1177.f8a795e"
```
## Describe your issue here

`nix-shell -p gnustep-make` ends with error
```
bash: /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/Library/GNUstep/Makefiles/GNUstep.sh: No such file or directory
```
### Expected result

Working `make` executable
### Actual result

No `make` installed
### Steps to reproduce / full log
```
>> nix-shell -p gnustep-make
these derivations will be built:
  /nix/store/rd49f1f4b2wnzsck0x4lmixl2d2a046w-gnustep-make-2.6.6.tar.gz.drv
  /nix/store/snsmxhfpg3fm6h3libsw5v010v5p0ljk-make-1.0.drv
building path(s) ‘/nix/store/5mp18dzcswfca57b11m3yj52nmzs53bh-gnustep-make-2.6.6.tar.gz’

trying http://ftpmain.gnustep.org/pub/gnustep/core/gnustep-make-2.6.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  563k  100  563k    0     0  2906k      0 --:--:-- --:--:-- --:--:-- 3680k
building path(s) ‘/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0’
unpacking sources
unpacking source archive /nix/store/5mp18dzcswfca57b11m3yj52nmzs53bh-gnustep-make-2.6.6.tar.gz
source root is gnustep-make-2.6.6
patching sources
configuring
configure flags: --prefix=/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables...
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking how to run the C preprocessor... gcc -E
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking for grep that handles long lines and -e... /nix/store/n5wl4pv58phmx46n1hl40ghbqx862a1r-gnugrep-2.21/bin/grep
checking for egrep... /nix/store/n5wl4pv58phmx46n1hl40ghbqx862a1r-gnugrep-2.21/bin/grep -E
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking for library combo... gnu-gnu-gnu
checking for apple compiler flags... yes
checking for ar... ar
checking for dlltool... no
checking for ranlib... ranlib
checking for a BSD-compatible install... /nix/store/bh5491qh0ppqb1r8qkw4lrylzh0qydx8-coreutils-8.24/bin/install -c
checking if 'install -p' works... yes
checking if we should use 'install -p' when installing files... yes
checking whether ln -s works... yes
checking for gnutar... no
checking for gtar... no
checking for chown... chown
checking if we should enable strict gnustep-make version 2 mode by default... no
checking for GNUstep filesystem layout to use... default layout: 'fhs'
checking if we manage to import the filesystem layout configuration... ok
checking for prefix... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0
checking for GNUstep configuration file to use... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/etc/GNUstep/GNUstep.conf
checking if we should import an existing configuration file... no
checking for user config file to use... .GNUstep.conf
checking if the obsolete --with-user-dir option was used... no: good
checking for user defaults dir to use... GNUstep/Defaults
checking for GNUSTEP_MAKEFILES to use... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles
checking for flattened directory structure... yes
configure: Now printing the filesystem layout configuration.
checking for System Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/Applications
checking for System Admin Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/Applications
checking for System Web Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/WebApplications
checking for System Tools directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin
checking for System Admin Tools directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/sbin
checking for System Library directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep
checking for System Headers directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/include
checking for System Libraries directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib
checking for System Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Documentation
checking for System Info Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/info
checking for System Man Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/man
checking for Network Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/Applications
checking for Network Admin Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/Applications
checking for Network Web Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/WebApplications
checking for Network Tools directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin
checking for Network Admin Tools directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/sbin
checking for Network Library directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep
checking for Network Headers directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/include
checking for Network Libraries directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib
checking for Network Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Documentation
checking for Network Info Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/info
checking for Network Man Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/man
checking for Local Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/Applications
checking for Local Admin Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/Applications
checking for Local Web Applications directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep/WebApplications
checking for Local Tools directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin
checking for Local Admin Tools directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/sbin
checking for Local Library directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib/GNUstep
checking for Local Headers directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/include
checking for Local Libraries directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/lib
checking for Local Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Documentation
checking for Local Info Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/info
checking for Local Man Documentation directory... /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/man
checking for User Applications directory... GNUstep/Applications
checking for User Admin Applications directory... GNUstep/Applications/Admin
checking for User Web Applications directory... GNUstep/WebApplications
checking for User Tools directory... GNUstep/Tools
checking for User Admin Tools directory... GNUstep/Tools/Admin
checking for User Library directory... GNUstep/Library
checking for User Headers directory... GNUstep/Library/Headers
checking for User Libraries directory... GNUstep/Library/Libraries
checking for User Documentation directory... GNUstep/Library/Documentation
checking for User Info Documentation directory... GNUstep/Library/Documentation/info
checking for User Man Documentation directory... GNUstep/Library/Documentation/man
checking for System User directory... /home
checking for Network User directory... /home
checking for Local User directory... /home
checking for custom shared objc library... NONE
checking for the flag to link libobjc... -lobjc
checking whether objc has thread support... no
checking whether Objective-C++ is supported... no
checking whether we should use the nonfragile ABI... not requested by user
checking for the flag to use to do partial linking... -r
checking for the GCC version... version: 4.9
checking whether the compiler is clang... no
checking whether the compiler supports native ObjC exceptions... no
checking if the compiler supports autodependencies... yes: gcc version is 4.9 >= 3.0
checking if the compiler supports precompiled headers... no: old or buggy gcc
checking if the compiler requires -shared flag to build for Solaris... yes: gcc version is 4.9 >= 4.0
checking if we should enable 'make debug=yes' by default... no
checking for gmake... no
checking for gnumake... no
checking for make... make
checking for the GNU Make version... version: 4.1
checking for GNU Make >= 3.79... yes
checking if GNU Make has the info function... yes
checking if we should strip makefiles after installation... no
checking if we should enable support for parallel building... yes
checking for the version of gnustep-make we are compiling... 2.6.6
checking for latex2html... no
checking for bash... /nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/bash
checking for test... /nix/store/bh5491qh0ppqb1r8qkw4lrylzh0qydx8-coreutils-8.24/bin/test
configure: creating ./config.status
config.status: creating config-noarch.make
config.status: creating config.make
config.status: creating openapp
config.status: creating opentool
config.status: creating executable.template
config.status: creating GNUmakefile
config.status: creating GNUstep.conf
config.status: creating GNUstep-strict-v2.conf
config.status: creating GNUstep.sh
config.status: creating GNUstep.csh
config.status: creating fixpath.sh
config.status: creating gnustep-make.spec
config.status: creating gnustep-config
config.status: creating TestFramework/gnustep-tests
config.status: creating filesystem.make
config.status: creating filesystem.sh
config.status: creating filesystem.csh
config.status: executing default commands
building
make flags: SHELL=/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/bash
Thanks.  All is ready: type 'make install' to install gnustep-make.
installing
install flags: install SHELL=/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/bash   DESTDIR=$(out)
Creating system tools directory: /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin
Creating makefile directories in: /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles
Installing GNUstep configuration file in /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/etc/GNUstep/GNUstep.conf
Installing gnustep-make support software
Installing makefiles
Installing Test Framework scripts
Installing Test Framework support files
Installing (and compressing) manpages
post-installation fixup
patching ELF executables and libraries in /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/cpu.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/vendor.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/executable.template
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/relative_path.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/strip_makefiles.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/config.sub
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/clean_os.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/fixpath.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/clean_cpu.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/print_unique_pathlist.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/app-wrapper.template
missing ELF header
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/config.guess
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/install-sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/mkinstalldirs
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/TestFramework/Summary.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/java-executable.template
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/os.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/clean_vendor.sh
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/openapp
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/gnustep-config
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/debugapp
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/gnustep-tests
not an ELF executable
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/opentool
not an ELF executable
gzipping man pages in /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0
stripping (with flags -S) in /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin
strip:/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/openapp: File format not recognized
strip:/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/gnustep-config: File format not recognized
strip:/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/debugapp: File format not recognized
strip:/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/gnustep-tests: File format not recognized
strip:/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/opentool: File format not recognized
patching script interpreter paths in /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/cpu.sh: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/vendor.sh: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/executable.template: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/relative_path.sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/strip_makefiles.sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/clean_os.sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/fixpath.sh: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/clean_cpu.sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/print_unique_pathlist.sh: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/app-wrapper.template: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/mkinstalldirs: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/TestFramework/Summary.sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/java-executable.template: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/os.sh: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/share/GNUstep/Makefiles/clean_vendor.sh: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/openapp: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/gnustep-config: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/debugapp: interpreter directive changed from "/bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
/nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/bin/opentool: interpreter directive changed from " /bin/sh" to "/nix/store/12h8h2drnvla4005hvhx1dm259ck0la9-bash-4.3-p42/bin/sh  "
bash: /nix/store/fdzwk0bdimbi8389akmj7k1bm39xmgw7-make-1.0/Library/GNUstep/Makefiles/GNUstep.sh: No such file or directory

>>
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14265
