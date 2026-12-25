From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnustep (unar)
Date: Fri, 25 Dec 2026 13:02:17 +0000
Message-ID: <607207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607207
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install unar which needs gnustep.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

cant find any build for 27.05

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2m1s9hvwpj8j4r6p648j4bhgasipgpil-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/i07kvf0gv46wn7002x2ddqyydavxh8a1-fixup-paths.patch
patching file Makefile.postamble
Hunk #1 succeeded at 50 (offset 12 lines).
Hunk #2 succeeded at 66 (offset 12 lines).
patching file Source/NSPathUtilities.m
Hunk #5 succeeded at 520 (offset 2 lines).
Hunk #6 succeeded at 1309 (offset 1 line).
Hunk #7 succeeded at 2308 (offset 40 lines).
Hunk #8 succeeded at 2337 (offset 40 lines).
Hunk #9 succeeded at 2353 (offset 40 lines).
Hunk #10 succeeded at 2363 (offset 40 lines).
Hunk #11 succeeded at 2381 (offset 40 lines).
Hunk #12 succeeded at 2399 (offset 40 lines).
Hunk #13 succeeded at 2409 (offset 40 lines).
Hunk #14 succeeded at 2419 (offset 40 lines).
Hunk #15 succeeded at 2435 (offset 40 lines).
Hunk #16 succeeded at 2574 (offset 41 lines).
Hunk #17 succeeded at 2632 with fuzz 1 (offset 67 lines).
Hunk #18 succeeded at 2644 (offset 67 lines).
Hunk #19 succeeded at 2657 (offset 67 lines).
Hunk #20 succeeded at 2667 (offset 67 lines).
Hunk #21 succeeded at 2706 (offset 67 lines).
Hunk #22 succeeded at 2754 (offset 67 lines).
Hunk #23 succeeded at 2802 (offset 67 lines).
Hunk #24 succeeded at 2827 (offset 67 lines).
Hunk #25 succeeded at 2835 (offset 67 lines).
applying patch /nix/store/63gcyrdgiagpwrcvgvzxlgfvh20r6knb-bd5f2909e6edc8012a0a6e44ea1402dfbe1353a4.patch
patching file Headers/Foundation/NSString.h
Hunk #1 succeeded at 673 (offset 191 lines).
patching file Source/GSString.m
patching file Source/NSString.m
Hunk #1 succeeded at 4134 (offset 8 lines).
Hunk #2 succeeded at 4172 (offset 8 lines).
applying patch /nix/store/qnclr1sn73www75a1kszyknrwgb2jjw6-37913d006d96a6bdcb963f4ca4889888dcce6094.patch
patching file Source/Additions/GSXML.m
applying patch /nix/store/ixj9dnh0sswkdxmh43n12yygzrwm8ry1-b4feee311f2beaf499a5742967213f523de30f16.patch
patching file Headers/GNUstepBase/GSBlocks.h
patching file Source/NSNotificationCenter.m
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/sh"
configure flags: --prefix=/nix/store/xmh7z2qdbdzsb6zx41gybh8j4xcqgq8h-gnustep-base-1.29.0 --bindir=/nix/store/xmh7z2qdbdzsb6zx41gybh8j4xcqgq8h-gnustep-base-1.29.0/bin --sbindir=/nix/store/xmh7z2qdbdzsb6zx41gybh8j4xcqgq8h-gnustep-base-1.29.0/sbin --includedir=/nix/store/im6cnmm8r0xjfc7z50dip1v5b1jrzq3r-gnustep-base-1.29.0-dev/include --mandir=/nix/store/xmh7z2qdbdzsb6zx41gybh8j4xcqgq8h-gnustep-base-1.29.0/share/man --infodir=/nix/store/xmh7z2qdbdzsb6zx41gybh8j4xcqgq8h-gnustep-base-1.29.0/share/info --docdir=/nix/store/xmh7z2qdbdzsb6zx41gybh8j4xcqgq8h-gnustep-base-1.29.0/share/doc/gnustep-base --libdir=/nix/store/fvh24vc6bkyah02nb59d6sc7ian6qvfh-gnustep-base-1.29.0-lib/lib --libexecdir=/nix/store/fvh24vc6bkyah02nb59d6sc7ian6qvfh-gnustep-base-1.29.0-lib/libexec --localedir=/nix/store/fvh24vc6bkyah02nb59d6sc7ian6qvfh-gnustep-base-1.29.0-lib/share/locale
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for GNUstep configuration file to use at runtime... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/etc/GNUstep/GNUstep.conf
checking whether the GNUstep.conf file path can be set in the environment... yes
checking if we should import an existing configuration file now... yes
checking for default GNUstep configuration file to use... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/etc/GNUstep/GNUstep.conf
trying to import "/nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/etc/GNUstep/GNUstep.conf"
configure: If this fails, please run configure again with the --disable-importing-config-file option or specifying an alternative file using the --with-default-config= option
checking for GNUstep-base installation domain... LOCAL
checking if we are hardcoding any relative paths in gnustep-base... no
configure: We store the following filesystem layout into gnustep-base, to be used when no config file is found
checking for Makefiles directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/share/GNUstep/Makefiles
checking for user defaults directory... GNUstep/Defaults
checking for user config file... .GNUstep.conf
checking for System Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/lib/GNUstep/Applications
checking for System Admin Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/lib/GNUstep/Applications
checking for System Web Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/lib/GNUstep/WebApplications
checking for System Tools directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/bin
checking for System Admin Tools directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/sbin
checking for System Library directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/lib/GNUstep
checking for System Libraries directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/lib
checking for System Headers directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/include
checking for System Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/share/GNUstep/Documentation
checking for System Info Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/share/info
checking for System Man Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/share/man
checking for Network Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep/Applications
checking for Network Admin Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep/Applications
checking for Network Web Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/lib/GNUstep/WebApplications
checking for Network Tools directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/bin
checking for Network Admin Tools directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/sbin
checking for Network Library directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep
checking for Network Libraries directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib
checking for Network Headers directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/include
checking for Network Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/share/GNUstep/Documentation
checking for Network Info Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/share/info
checking for Network Man Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/share/man
checking for Local Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep/Applications
checking for Local Admin Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep/Applications
checking for Local Web Applications directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep/WebApplications
checking for Local Tools directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/bin
checking for Local Admin Tools directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/sbin
checking for Local Library directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib/GNUstep
checking for Local Libraries directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/lib
checking for Local Headers directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/include
checking for Local Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/share/GNUstep/Documentation
checking for Local Info Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/share/info
checking for Local Man Documentation directory... /nix/store/y52m5639hcp16mwj6wxakblm699l3vgw-gnustep-make-2.9.3/local/share/man
checking for User Applications directory... GNUstep/Applications
checking for User Admin Applications directory... GNUstep/Applications/Admin
checking for User Web Applications directory... GNUstep/WebApplications
checking for User Tools directory... GNUstep/Tools
checking for User Admin Tools directory... GNUstep/Tools/Admin
checking for User Library directory... GNUstep/Library
checking for User Libraries directory... GNUstep/Library/Libraries
checking for User Headers directory... GNUstep/Library/Headers
checking for User Documentation directory... GNUstep/Library/Documentation
checking for User Info Documentation directory... GNUstep/Library/Documentation/info
checking for User Man Documentation directory... GNUstep/Library/Documentation/man
checking for System User directory... /home
checking for Network User directory... /home
checking for Local User directory... /home
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/bin/grep -E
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
checking whether the compiler is clang... yes
checking for _LARGEFILE_SOURCE value needed for large files... no
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for off_t... yes
checking whether the compiler supports atomic operations... yes
checking for whoami... /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/whoami
checking pkg-config is at least version 0.9.0... yes
checking the Objective-C runtime... Next Gen
checking for custom shared objc library... NONE
checking objc/runtime.h usability... yes
checking objc/runtime.h presence... yes
checking for objc/runtime.h... yes
checking objc/objc.h usability... yes
checking objc/objc.h presence... yes
checking for objc/objc.h... yes
configure: for gdomap network details
checking for variable length socket addresses... not found
checking for compiler visibility attribute support... found
checking whether SO_REUSEADDR is broken... no
checking for objc threading flags...   -lpthread
checking whether byte ordering is bigendian... no
checking size of void*... 8
checking size of short... 2
checking size of int... 4
checking size of long... 8
checking size of long long... 8
checking size of float... 4
checking size of double... 8
checking for working INTPTR_MAX, INTPTR_MIN, UINTPTR_MAX... yes
checking loading of constructor functions... yes
checking windows.h usability... no
checking windows.h presence... no
checking for windows.h... no
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking for dynamic linker type... simple
checking for dladdr in -ldl... yes
checking for dladdr... yes
checking for gethostbyname... yes
checking for getaddrinfo... yes
checking pthread.h usability... yes
checking pthread.h presence... yes
checking for pthread.h... yes
checking for pthread_np.h... no
checking size of pthread_mutex_t... 40
checking for pthread_mutex_t.__data.__owner... yes
checking size of pthread_cond_t... 48
checking alignment of pthread_mutex_t... 8
checking alignment of pthread_cond_t... 8
checking for pthread_join in -lpthread... yes
checking for pthread_getthreadid_np... no
checking for pthread_main_np... no
checking for sched_yield in -lrt... yes
checking for pthread_setname_np()... glibc
checking for pthread_spin_lock... yes
checking for nanosleep... yes
checking for usleep... yes
checking for Sleep... no
checking for objc_root_class attribute support... found
checking for gettid()... yes
checking whether objc really works... yes
checking if the compiler supports -fconstant-string-class... no
configure: error: Your compiler does not appear to implement the -fconstant-string-class option needed for support of strings.  Please check for a more recent version or consider using --enable-nxconstantstring
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

gnustep @dblsaiko
unar @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607207
