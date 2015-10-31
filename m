From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: mosh: v1.2.5 fails to build
Date: Sat, 31 Oct 2015 15:27:31 +0000
Message-ID: <10611.c152742778@nixpkgs.nixlore.dev>
In-Reply-To: <10611@nixpkgs.nixlore.dev>
References: <10611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10611#issuecomment-152742778
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mosh fails to build with the new pure Darwin setup too.

```
check flags: SHELL=/nix/store/jxbyzscwyrrhcd2nn7hw71inbrz1zvng-bash-4.3-p42/bin/bash
Running Mkbootstrap for IO::Tty ()
chmod 644 Tty.bs
PERL_DL_NONLAZY=1 /nix/store/53nx9qw9xd7896vnzshxln0f40pgrcf4-perl-5.20.2/bin/perl "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
# Configuration: -DHAVE_GRANTPT -DHAVE_POSIX_OPENPT -DHAVE_PTSNAME -DHAVE_SIGACTION -DHAVE_STRLCPY -DHAVE_TERMIOS_H -DHAVE_TTYNAME -DHAVE_UNLOCKPT -DHAVE_UTIL_H
# Checking for appropriate ioctls:
# TIOCNOTTY
# TIOCSCTTY
trying posix_openpt()...
pty_allocate(nonfatal): posix_openpt(): Operation not permitted at /private/var/folders/0_/ldrvd84j5b712wbnfrg7z_700000gn/T/nix-build-perl-IO-Tty-1.12.drv-1/IO-Tty-1.12/blib/lib/IO/Pty.pm line 24.
trying BSD /dev/pty??...
Cannot open a pty at t/test.t line 32.

#   Failed test '0 exit code from forked child - Checking that returned fd's don't clash with stdin/out/err'
#   at t/test.t line 46.
#          got: '512'
#     expected: '0'
#  === Checking if child gets pty as controlling terminal
trying posix_openpt()...
pty_allocate(nonfatal): posix_openpt(): Operation not permitted at /private/var/folders/0_/ldrvd84j5b712wbnfrg7z_700000gn/T/nix-build-perl-IO-Tty-1.12.drv-1/IO-Tty-1.12/blib/lib/IO/Pty.pm line 24.
trying BSD /dev/pty??...
Cannot open a pty at t/test.t line 52.
# Looks like you planned 5 tests but ran 2.
# Looks like you failed 1 test of 2 run.
# Looks like your test exited with 2 just after 2.
t/test.t ..
Dubious, test returned 2 (wstat 512, 0x200)
Failed 4/5 subtests

Test Summary Report
-------------------
t/test.t (Wstat: 512 Tests: 2 Failed: 1)
  Failed test:  2
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 5 tests but ran 2.
Files=1, Tests=2,  0 wallclock secs ( 0.02 usr  0.00 sys +  0.04 cusr  0.05 csys =  0.11 CPU)
Result: FAIL
Failed 1/1 test programs. 1/2 subtests failed.
Makefile:1025: recipe for target 'test_dynamic' failed
make: *** [test_dynamic] Error 2
builder for ‘/nix/store/gicx191yvz3njic09873y70g98f2x954-perl-IO-Tty-1.12.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/6lzj0fv1qi9j5cn9r7fjwppv1adbdwjm-mosh-1.2.5.drv’: 1 dependencies couldn't be built
```

I tried to build without chroot using the command below, which resulted in the error reported here.

```
nix-store --realise /nix/store/6lzj0fv1qi9j5cn9r7fjwppv1adbdwjm-mosh-1.2.5.drv --option build-use-chroot false
```
