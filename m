From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: perl-Compress-Raw-Bzip2 fails tests
Date: Thu, 21 Jan 2016 18:19:46 +0000
Message-ID: <12526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12526
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: very recent `closure-size` with `master` and `staging` merged.

```
[deepfire@andromedae:~]$ nsr /nix/store/z3p97ggfm9ndwky4k7s54dl92l8s2l7y-perl-Compress-Raw-Bzip2-2.064.drv
these derivations will be built:
  /nix/store/z3p97ggfm9ndwky4k7s54dl92l8s2l7y-perl-Compress-Raw-Bzip2-2.064.drv
building path(s) ‘/nix/store/dxikvm6g62hspb3sbwx6xhxic12p1lwh-perl-Compress-Raw-Bzip2-2.064-docdev’, ‘/nix/store/qnvryzzp6qvpjcl20i7a7q3b0w20aqj7-perl-Compress-Raw-Bzip2-2.064’
unpacking sources
unpacking source archive /nix/store/7zfzbiwc2i989klz1815msq4v5m7mm2y-Compress-Raw-Bzip2-2.064.tar.gz
source root is Compress-Raw-Bzip2-2.064
setting SOURCE_DATE_EPOCH to timestamp 1391282070 of file Compress-Raw-Bzip2-2.064/META.yml
patching sources
configuring
patching ./Makefile.PL...
Up/Downgrade not needed.
Checking if your kit is complete...
Looks good
Warning (mostly harmless): No library found for -lbz2
Generating a Unix-style Makefile
Writing Makefile for Compress::Raw::Bzip2
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
building
make flags: SHELL=/nix/store/q0yqjxm9p9x8y5rrz1cslamxv41mg93m-bash-4.3-p42/bin/bash    
cp lib/Compress/Raw/Bzip2.pm blib/lib/Compress/Raw/Bzip2.pm
Running Mkbootstrap for Compress::Raw::Bzip2 ()
chmod 644 Bzip2.bs
/nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/bin/perl /nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/lib/perl5/5.20.3/ExtUtils/xsubpp  -typemap /nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/lib/perl5/5.20.3/ExtUtils/typemap -typemap typemap  Bzip2.xs > Bzip2.xsc && mv Bzip2.xsc Bzip2.c
cc -c  -I/nix/store/v4wda233n175svkxyggxgy1girkvm6b5-bzip2-1.0.6-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -O2   -DVERSION=\"2.064\" -DXS_VERSION=\"2.064\" -fPIC "-I/nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/lib/perl5/5.20.3/x86_64-linux-thread-multi/CORE"  -DBZ_NO_STDIO -DUSE_PPPORT_H Bzip2.c
rm -f blib/arch/auto/Compress/Raw/Bzip2/Bzip2.so
cc  -shared -O2 -L/nix/store/jzxijh4agm2hs6waxwv335jvlxfmm3zf-glibc-2.21/lib -fstack-protector Bzip2.o  -o blib/arch/auto/Compress/Raw/Bzip2/Bzip2.so  \
        \

chmod 755 blib/arch/auto/Compress/Raw/Bzip2/Bzip2.so
/nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/bin/perl -MExtUtils::Command::MM -e 'cp_nonempty' -- Bzip2.bs blib/arch/auto/Compress/Raw/Bzip2/Bzip2.bs 644
Manifying blib/man3/Compress::Raw::Bzip2.3
running tests
check flags: SHELL=/nix/store/q0yqjxm9p9x8y5rrz1cslamxv41mg93m-bash-4.3-p42/bin/bash    
Running Mkbootstrap for Compress::Raw::Bzip2 ()
chmod 644 Bzip2.bs
PERL_DL_NONLAZY=1 /nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/bin/perl "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/000prereq.t ...... ok
#     Failed test (t/01bzip2.t at line 39)
#     Tried to use 'Compress::Raw::Bzip2'.
#     Error:  Can't load '/tmp/nix-build-perl-Compress-Raw-Bzip2-2.064.drv-0/Compress-Raw-Bzip2-2.064/blib/arch/auto/Compress/Raw/Bzip2/Bzip2.so' for module Compress::Raw::Bzip2: /tmp/nix-build-perl-Compress-Raw-Bzip2-2.064.drv-0/Compress-Raw-Bzip2-2.064/blib/arch/auto/Compress/Raw/Bzip2/Bzip2.so: undefined symbol: BZ2_bzlibVersion at /nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/lib/perl5/5.20.3/x86_64-linux-thread-multi/DynaLoader.pm line 193.
#  at (eval 3) line 2.
# Compilation failed in require at (eval 3) line 2.
# BEGIN failed--compilation aborted at t/01bzip2.t line 39.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 99.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 109.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 114.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 116.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 122.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 131.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 142.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 142.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 146.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 162.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 167.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 169.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 176.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 183.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 183.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 187.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 205.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 212.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 215.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 217.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 225.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 231.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 231.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 235.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 253.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 257.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 265.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 275.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 279.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 286.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 295.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 310.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 311.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 319.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 330.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 366.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 368.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 379.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 398.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 405.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 410.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 412.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 420.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 428.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 428.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 431.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 447.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 449.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 458.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 467.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 487.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 494.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 498.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 500.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 507.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 515.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 515.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 518.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 533.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 540.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/01bzip2.t line 544.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 546.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 553.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 561.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/01bzip2.t line 561.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/01bzip2.t line 564.
Execution of t/01bzip2.t aborted due to compilation errors.
# Looks like you planned 173 tests but only ran 1.
# Looks like your test died just after 1.
t/01bzip2.t ........ 
Dubious, test returned 255 (wstat 65280, 0xff00)
Failed 173/173 subtests 
#     Failed test (t/09limitoutput.t at line 25)
#     Tried to use 'Compress::Raw::Bzip2'.
#     Error:  Attempt to reload Compress/Raw/Bzip2.pm aborted.
# Compilation failed in require at (eval 30) line 2.
# BEGIN failed--compilation aborted at t/09limitoutput.t line 25.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/09limitoutput.t line 103.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/09limitoutput.t line 37.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/09limitoutput.t line 41.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/09limitoutput.t line 43.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/09limitoutput.t line 51.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/09limitoutput.t line 70.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/09limitoutput.t line 83.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/09limitoutput.t line 91.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/09limitoutput.t line 114.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/09limitoutput.t line 123.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/09limitoutput.t line 125.
Execution of t/09limitoutput.t aborted due to compilation errors.
# Looks like you planned 88 tests but only ran 1.
# Looks like your test died just after 1.
t/09limitoutput.t .. 
Dubious, test returned 255 (wstat 65280, 0xff00)
Failed 88/88 subtests 

#     Failed test (t/19nonpv.t at line 24)
#     Tried to use 'Compress::Raw::Bzip2'.
#     Error:  Attempt to reload Compress/Raw/Bzip2.pm aborted.
# Compilation failed in require at (eval 30) line 2.
# BEGIN failed--compilation aborted at t/19nonpv.t line 24.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/19nonpv.t line 48.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/19nonpv.t line 56.
Bareword "BZ_RUN_OK" not allowed while "strict subs" in use at t/19nonpv.t line 59.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/19nonpv.t line 66.
Bareword "BZ_OK" not allowed while "strict subs" in use at t/19nonpv.t line 74.
Bareword "BZ_STREAM_END" not allowed while "strict subs" in use at t/19nonpv.t line 84.
Execution of t/19nonpv.t aborted due to compilation errors.
# Looks like you planned 21 tests but only ran 1.
# Looks like your test died just after 1.
t/19nonpv.t ........ 
Dubious, test returned 255 (wstat 65280, 0xff00)
Failed 21/21 subtests 
t/99pod.t .......... skipped: Test::Pod 1.00 required for testing POD

Test Summary Report
-------------------
t/01bzip2.t      (Wstat: 65280 Tests: 1 Failed: 1)
  Failed test:  1
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 173 tests but ran 1.
t/09limitoutput.t (Wstat: 65280 Tests: 1 Failed: 1)
  Failed test:  1
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 88 tests but ran 1.
t/19nonpv.t      (Wstat: 65280 Tests: 1 Failed: 1)
  Failed test:  1
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 21 tests but ran 1.
Files=5, Tests=4,  1 wallclock secs ( 0.06 usr  0.01 sys +  0.49 cusr  0.04 csys =  0.60 CPU)
Result: FAIL
Failed 3/5 test programs. 3/4 subtests failed.
Makefile:1014: recipe for target 'test_dynamic' failed
make: *** [test_dynamic] Error 255
builder for ‘/nix/store/z3p97ggfm9ndwky4k7s54dl92l8s2l7y-perl-Compress-Raw-Bzip2-2.064.drv’ failed with exit code 2
error: build of ‘/nix/store/z3p97ggfm9ndwky4k7s54dl92l8s2l7y-perl-Compress-Raw-Bzip2-2.064.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12526
