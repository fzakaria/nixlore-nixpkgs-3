From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macvim compilation errors on unstable channel
Date: Mon, 05 Sep 2016 07:18:13 +0000
Message-ID: <18310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18310
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix-build --no-out-link -A macvim '<nixpkgs>'

( ... )

/usr/bin/clang -c -I. -Iproto -DHAVE_CONFIG_H -DMACOS_X_UNIX -DFEAT_GUI_MACVIM -Wall -Wno-unknown-pragmas -pipe  "-Wno-error"  -g -O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=1      -I/nix/store/6q0xm8adhwdd30nrbvil73cr7fx3wg7q-tcl-8.6.6/include  -D_REENTRANT=1  -D_THREAD_SAFE=1  -D_DARWIN_C_SOURCE=1   -I/nix/store/in52025017w3dvphylgim6fyxxd4cwbw-libutil-osx-10.10.5/include -DDYNAMIC_PERL_DLL=\"libperl.dylib\"   -DPERL_DARWIN -fno-strict-aliasing -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE  -o objects/if_perl.o auto/if_perl.c
if_perl.xs:174:11: warning: 'Perl_croak_nocontext' macro redefined [-Wmacro-redefined]
#  define Perl_croak_nocontext dll_Perl_croak_nocontext
          ^
/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE/embed.h:1875:11: note: previous definition is here
#  define Perl_croak_nocontext  Perl_croak
          ^
In file included from if_perl.xs:565:
/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE/inline.h:20:5: error: use of undeclared identifier 'PERL_ARGS_ASSERT_AV_TOP_INDEX'
    PERL_ARGS_ASSERT_AV_TOP_INDEX;
    ^
/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE/inline.h:242:5: error: use of undeclared identifier 'PERL_ARGS_ASSERT_APPEND_UTF8_FROM_NATIVE_BYTE'
    PERL_ARGS_ASSERT_APPEND_UTF8_FROM_NATIVE_BYTE;
    ^
/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE/inline.h:274:5: error: use of undeclared identifier 'PERL_ARGS_ASSERT__IS_UTF8_CHAR_SLOW'
    PERL_ARGS_ASSERT__IS_UTF8_CHAR_SLOW;
    ^
/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE/inline.h:305:5: error: use of undeclared identifier 'PERL_ARGS_ASSERT_IS_SAFE_SYSCALL'
    PERL_ARGS_ASSERT_IS_SAFE_SYSCALL;
    ^
/nix/store/j51fs5851a9cdrl61mldar08z3i4l93q-perl-5.22.2/lib/perl5/5.22.2/darwin-2level/CORE/inline.h:390:5: error: use of undeclared identifier 'PERL_ARGS_ASSERT_SV_ONLY_TAINT_GMAGIC'
    PERL_ARGS_ASSERT_SV_ONLY_TAINT_GMAGIC;
    ^
1 warning and 5 errors generated.
make[1]: *** [Makefile:2698: objects/if_perl.o] Error 1
make[1]: Leaving directory '/private/var/folders/1k/8g0hnf7s40z8s6r3738d6m5m0000gn/T/nix-build-macvim-7.4.909.drv-0/macvim-75aa7774645adb586ab9010803773bd80e659254-src/src'
make: *** [Makefile:29: first] Error 2
builder for ‘/nix/store/aqh1j6q6a3rb7vw2q6xlch3zw5202ci4-macvim-7.4.909.drv’ failed with exit code 2
error: build of ‘/nix/store/aqh1j6q6a3rb7vw2q6xlch3zw5202ci4-macvim-7.4.909.drv’ failed
```
## Technical details
- System: OS X El Capitan
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: 16.09pre90351.e446b9f

/cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18310
