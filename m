From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Wed, 20 Nov 2019 15:24:20 +0000
Message-ID: <73819.c556052638@nixpkgs.nixlore.dev>
In-Reply-To: <73819@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#issuecomment-556052638
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output of `result/bin/perl -V`:
```
result/bin/perl -V
Summary of my perl5 (revision 5 version 30 subversion 0) configuration:

  Platform:
    osname=darwin
    osvers=darwin
    archname=darwin-thread-multi-2level
    uname='darwin x86_64 darwin '
    config_args='-de -Dcc=cc -Uinstallusrbinperl -Dinstallstyle=lib/perl5 -Duseshrplib -Dlocincpth=/no-such-path/include -Dloclibpth=/no-such-path/lib -Dusethreads -Dprefix=/nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0 -Dman1dir=/nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0/share/man/man1 -Dman3dir=/nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0/share/man/man3'
    hint=recommended
    useposix=true
    d_sigaction=define
    useithreads=define
    usemultiplicity=define
    use64bitint=define
    use64bitall=define
    uselongdouble=undef
    usemymalloc=n
    default_inc_excludes_dot=define
    bincompat5005=undef
  Compiler:
    cc='cc'
    ccflags ='-fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV'
    optimize='-O3'
    cppflags='-fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include'
    ccversion=''
    gccversion='4.2.1 Compatible Clang 7.1.0 (tags/RELEASE_710/final)'
    gccosandvers=''
    intsize=4
    longsize=8
    ptrsize=8
    doublesize=8
    byteorder=12345678
    doublekind=3
    d_longlong=define
    longlongsize=8
    d_longdbl=define
    longdblsize=16
    longdblkind=3
    ivtype='long'
    ivsize=8
    nvtype='double'
    nvsize=8
    Off_t='off_t'
    lseeksize=8
    alignbytes=8
    prototype=define
  Linker and Libraries:
    ld='cc'
    ldflags =' -mmacosx-version-min=10.12 -fstack-protector-strong -L/no-such-path/lib'
    libpth=
    libs=-lpthread -ldbm -ldl -lm -lutil -lc
    perllibs=-lpthread -ldl -lm -lutil -lc
    libc=
    so=dylib
    useshrplib=true
    libperl=libperl.dylib
    gnulibc_version=''
  Dynamic Linking:
    dlsrc=dl_dlopen.xs
    dlext=bundle
    d_dlsymun=undef
    ccdlflags=' '
    cccdlflags=' '
    lddlflags=' -mmacosx-version-min=10.12 -bundle -undefined dynamic_lookup -L/no-such-path/lib -fstack-protector-strong'


Characteristics of this binary (from libperl):
  Compile-time options:
    HAS_TIMES
    MULTIPLICITY
    PERLIO_LAYERS
    PERL_COPY_ON_WRITE
    PERL_DONT_CREATE_GVSV
    PERL_IMPLICIT_CONTEXT
    PERL_MALLOC_WRAP
    PERL_OP_PARENT
    PERL_PRESERVE_IVUV
    PERL_USE_SAFE_PUTENV
    USE_64_BIT_ALL
    USE_64_BIT_INT
    USE_ITHREADS
    USE_LARGE_FILES
    USE_LOCALE
    USE_LOCALE_COLLATE
    USE_LOCALE_CTYPE
    USE_LOCALE_NUMERIC
    USE_LOCALE_TIME
    USE_PERLIO
    USE_PERL_ATOF
    USE_REENTRANT_API
    USE_THREAD_SAFE_LOCALE
  Built under darwin
  Compiled at Nov 20 2019 14:55:38
  @INC:
    /nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0/lib/perl5/site_perl/5.30.0/darwin-thread-multi-2level
    /nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0/lib/perl5/site_perl/5.30.0
    /nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0/lib/perl5/5.30.0/darwin-thread-multi-2level
    /nix/store/am4vsg0bdzy6w5cpmjmvha5r4l2jkxnf-perl-5.30.0/lib/perl5/5.30.0
```
