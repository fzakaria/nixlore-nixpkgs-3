From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Tue, 26 Dec 2017 15:18:15 +0000
Message-ID: <23432.c353979242@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#issuecomment-353979242
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Right, so I came up with a minimal repro of my issue:
```shell
tracer:tmp alex$ cat default.nix
let
  pkgs = import <nixpkgs> {};
  ruby = pkgs.ruby_2_3;
  stdenv = pkgs.stdenv;
in
  stdenv.mkDerivation rec {
    name = "repro-scrypt-libsystem";

    buildInputs = [ ruby ];

    shellHook = ''
      export PROJECT_ROOT=$(pwd)
      export GEM_HOME="$PROJECT_ROOT/gems/${ruby.version}"
      export PATH="$GEM_HOME/bin:$PATH"
    '';
  }
tracer:tmp alex$ nix-shell --run 'gem install scrypt'
Building native extensions.  This could take a while...
ERROR:  Error installing scrypt:
	ERROR: Failed to build gem native extension.

    current directory: /Users/alex/tmp/gems/2.3.5/gems/scrypt-3.0.5/ext/scrypt
/nix/store/hm9pigz389gfvr07bid05axzvj93pz1m-ruby-2.3.5/bin/ruby -rubygems /Users/alex/tmp/gems/2.3.5/gems/rake-12.3.0/exe/rake RUBYARCHDIR=/Users/alex/tmp/gems/2.3.5/extensions/x86_64-darwin-16/2.3.0/scrypt-3.0.5 RUBYLIBDIR=/Users/alex/tmp/gems/2.3.5/extensions/x86_64-darwin-16/2.3.0/scrypt-3.0.5
mkdir -p x86_64-darwin
/nix/store/hm9pigz389gfvr07bid05axzvj93pz1m-ruby-2.3.5/bin/ruby -I/Users/alex/.gem/ruby/2.3.0/gems/ffi-compiler-1.0.1/lib/ffi-compiler/fake_ffi -I../../lib/scrypt /Users/alex/.gem/ruby/2.3.0/gems/ffi-compiler-1.0.1/lib/ffi-compiler/exporter.rb ../../lib/scrypt/scrypt_ext.rb ./scrypt_ext.h
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/crypto_scrypt.o -c ./crypto_scrypt.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/crypto_scrypt_smix.o -c ./crypto_scrypt_smix.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/crypto_scrypt_smix_sse2.o -c ./crypto_scrypt_smix_sse2.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/insecure_memzero.o -c ./insecure_memzero.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/memlimit.o -c ./memlimit.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/scrypt_calibrate.o -c ./scrypt_calibrate.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/scrypt_ext.o -c ./scrypt_ext.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/scryptenc_cpuperf.o -c ./scryptenc_cpuperf.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/sha256.o -c ./sha256.c
clang -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std=c99 -msse -msse2 -arch x86_64 -arch i386   -o x86_64-darwin/warnp.o -c ./warnp.c
clang -bundle -o x86_64-darwin/libscrypt_ext.bundle x86_64-darwin/crypto_scrypt.o x86_64-darwin/crypto_scrypt_smix.o x86_64-darwin/crypto_scrypt_smix_sse2.o x86_64-darwin/insecure_memzero.o x86_64-darwin/memlimit.o x86_64-darwin/scrypt_calibrate.o x86_64-darwin/scrypt_ext.o x86_64-darwin/scryptenc_cpuperf.o x86_64-darwin/sha256.o x86_64-darwin/warnp.o -fexceptions -arch x86_64 -arch i386
ld: warning: ld: warning: ignoring file /nix/store/lcnjkcr311np24c1xpksj37mav4w477n-clang-4.0.1/bin/../lib/clang/4.0.1/lib/darwin/libclang_rt.osx.a, missing required architecture i386 in file /nix/store/lcnjkcr311np24c1xpksj37mav4w477n-clang-4.0.1/bin/../lib/clang/4.0.1/lib/darwin/libclang_rt.osx.a (2 slices)ignoring file /nix/store/ppphs7gv2li296n1wdy0jq2kk6gwxhya-Libsystem-osx-10.11.6/lib/libSystem.dylib, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/ppphs7gv2li296n1wdy0jq2kk6gwxhya-Libsystem-osx-10.11.6/lib/libSystem.dylib

Undefined symbols for architecture i386:
  "___assert_rtn", referenced from:
      _PBKDF2_SHA256 in sha256.o
  "___error", referenced from:
      _crypto_scrypt in crypto_scrypt.o
      __crypto_scrypt in crypto_scrypt.o
      _memtouse in memlimit.o
      _libcperciva_warn in warnp.o
  "___stack_chk_fail", referenced from:
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
  "___stack_chk_guard", referenced from:
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      _crypto_scrypt in crypto_scrypt.o
      _salsa20_8 in crypto_scrypt_smix.o
      _memtouse in memlimit.o
      _calibrate in scrypt_calibrate.o
      _scryptenc_cpuperf in scryptenc_cpuperf.o
      _libcperciva_SHA256_Update in sha256.o
      _libcperciva_SHA256_Final in sha256.o
      ...
      ...
  "___stderrp", referenced from:
      _libcperciva_warn in warnp.o
      _libcperciva_warnx in warnp.o
  "_abort", referenced from:
      _crypto_scrypt in crypto_scrypt.o
  "_atexit", referenced from:
      _warnp_setprogname in warnp.o
  "_fprintf", referenced from:
      _libcperciva_warn in warnp.o
  "_fputs$UNIX2003", referenced from:
      _libcperciva_warn in warnp.o
      _libcperciva_warnx in warnp.o
  "_free", referenced from:
      __crypto_scrypt in crypto_scrypt.o
      _warnp_setprogname in warnp.o
      _done in warnp.o
  "_fwrite$UNIX2003", referenced from:
      _libcperciva_warn in warnp.o
      _libcperciva_warnx in warnp.o
  "_getrlimit$UNIX2003", referenced from:
      _memtouse in memlimit.o
  "_gettimeofday", referenced from:
      _scryptenc_cpuperf in scryptenc_cpuperf.o
  "_malloc", referenced from:
      __crypto_scrypt in crypto_scrypt.o
  "_memcmp", referenced from:
      _crypto_scrypt in crypto_scrypt.o
  "_memcpy", referenced from:
      __SHA256_Update in sha256.o
      __SHA256_Final in sha256.o
      _PBKDF2_SHA256 in sha256.o
  "_mmap$UNIX2003", referenced from:
      __crypto_scrypt in crypto_scrypt.o
  "_munmap$UNIX2003", referenced from:
      __crypto_scrypt in crypto_scrypt.o
  "_strdup", referenced from:
      _warnp_setprogname in warnp.o
  "_strerror$UNIX2003", referenced from:
      _libcperciva_warn in warnp.o
  "_strlen", referenced from:
      _crypto_scrypt in crypto_scrypt.o
  "_sysconf", referenced from:
      _memtouse in memlimit.o
  "_vfprintf", referenced from:
      _libcperciva_warn in warnp.o
      _libcperciva_warnx in warnp.o
ld: symbol(s) not found for architecture i386
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
rake aborted!
Command failed with status (1): [clang -bundle -o x86_64-darwin/libscrypt_e...]
/Users/alex/.gem/ruby/2.3.0/gems/ffi-compiler-1.0.1/lib/ffi-compiler/compile_task.rb:153:in `block in define_task!'
/Users/alex/tmp/gems/2.3.5/gems/rake-12.3.0/exe/rake:27:in `<main>'
Tasks: TOP => default => x86_64-darwin/libscrypt_ext.bundle
(See full trace by running task with --trace)

rake failed, exit code 1

Gem files will remain installed in /Users/alex/tmp/gems/2.3.5/gems/scrypt-3.0.5 for inspection.
Results logged to /Users/alex/tmp/gems/2.3.5/extensions/x86_64-darwin-16/2.3.0/scrypt-3.0.5/gem_make.out
tracer:tmp alex$
```
It's interesting that the following works though:
```shell
tracer:foo alex$ GEM_HOME=$(pwd)/gems nix-shell --packages ruby_2_3

[nix-shell:~/tmp/foo]$ gem install scrypt
Fetching: rake-12.3.0.gem (100%)
Successfully installed rake-12.3.0
Fetching: ffi-1.9.18.gem (100%)
Building native extensions.  This could take a while...
Successfully installed ffi-1.9.18
Fetching: ffi-compiler-1.0.1.gem (100%)
Successfully installed ffi-compiler-1.0.1
Fetching: scrypt-3.0.5.gem (100%)
Building native extensions.  This could take a while...
Successfully installed scrypt-3.0.5
Parsing documentation for rake-12.3.0
Installing ri documentation for rake-12.3.0
Parsing documentation for ffi-1.9.18
Installing ri documentation for ffi-1.9.18
Parsing documentation for ffi-compiler-1.0.1
Installing ri documentation for ffi-compiler-1.0.1
Parsing documentation for scrypt-3.0.5
Installing ri documentation for scrypt-3.0.5
Done installing documentation for rake, ffi, ffi-compiler, scrypt after 18 seconds
4 gems installed
```
