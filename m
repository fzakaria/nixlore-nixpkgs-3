From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timerecurrence not building
Date: Wed, 09 Dec 2015 19:17:09 +0000
Message-ID: <11582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11582
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixos-version
16.03pre73106.b1dca6c (Emu)
$ nix-shell --version
nix-shell (Nix) 1.10
```
Getting `time-recurrence` and building fails during the testing stage. I believe that tests are not expected to compile for `timerecurrence` because its test-suite flag is disabled by default. However, it is clearly getting enabled for the build.

Below is the full output:
```
$ nix-shell -p haskellPackages.time-recurrence
these derivations will be built:
  /nix/store/qr6n1g9x5819l56mq9cnxz46nzs517ny-time-recurrence-0.9.2.drv
building path(s) ‘/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2’
setupCompilerEnvironmentPhase
Build with /nix/store/h0i71d1bi6a75rndb59yk3nas83yajd4-ghc-7.10.2.
unpacking sources
unpacking source archive /nix/store/ch14yd9f2q340bjdcynpw6q7s89s82zx-time-recurrence-0.9.2.tar.gz
source root is time-recurrence-0.9.2
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/time-recurrence-0.9.2/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-time-recurrence-0.9.2.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-time-recurrence-0.9.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-time-recurrence-0.9.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/lib/ghc-7.10.2/time-recurrence-0.9.2 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring time-recurrence-0.9.2...
Flags chosen: test-suite=False
Dependency HUnit ==1.2.*: using HUnit-1.2.5.2
Dependency base ==4.*: using base-4.8.1.0
Dependency data-ordlist >=0.4.5: using data-ordlist-0.4.7.0
Dependency mtl >=2.0 && <2.3: using mtl-2.2.1
Dependency old-locale ==1.0.*: using old-locale-1.0.0.7
Dependency test-framework >=0.8: using test-framework-0.8.1.1
Dependency test-framework-hunit >=0.3.0: using test-framework-hunit-0.3.0.2
Dependency time >=1.4 && <2: using time-1.5.0.1
Using Cabal-1.22.4.0 compiled by ghc-7.10
Using compiler: ghc-7.10.2
Using install prefix:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2
Binaries installed in:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/bin
Libraries installed in:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/lib/ghc-7.10.2/time-recurrence-0.9.2
Private binaries installed in:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/libexec
Data files installed in:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/share/x86_64-linux-ghc-7.10.2/time-recurrence-0.9.2
Documentation installed in:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/share/doc/x86_64-linux-ghc-7.10.2/time-recurrence-0.9.2
Configuration files installed in:
/nix/store/g51wani86yafwydqadfapnayy7wzm6ax-time-recurrence-0.9.2/etc
No alex found
Using ar found on system at:
/nix/store/390z7i593kfnysfyx4sawlgxi8fvw074-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
Using gcc version 4.9.3 given by user at:
/nix/store/k495n2di6l9lq5blrxyi1m4a5pb6n7pa-gcc-wrapper-4.9.3/bin/gcc
Using ghc version 7.10.2 found on system at:
/nix/store/h0i71d1bi6a75rndb59yk3nas83yajd4-ghc-7.10.2/bin/ghc
Using ghc-pkg version 7.10.2 found on system at:
/nix/store/h0i71d1bi6a75rndb59yk3nas83yajd4-ghc-7.10.2/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.16.1 found on system at:
/nix/store/h0i71d1bi6a75rndb59yk3nas83yajd4-ghc-7.10.2/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/h0i71d1bi6a75rndb59yk3nas83yajd4-ghc-7.10.2/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/h0i71d1bi6a75rndb59yk3nas83yajd4-ghc-7.10.2/bin/hsc2hs
Using hscolour version 1.22 found on system at:
/nix/store/sha1ywqd9q07yq5zrbxai2wy3sps6pm2-hscolour-1.23/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/k495n2di6l9lq5blrxyi1m4a5pb6n7pa-gcc-wrapper-4.9.3/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.23 found on system at:
/nix/store/390z7i593kfnysfyx4sawlgxi8fvw074-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/622ych28qrgjsn2mwiwhf7rf06hllp8b-gnutar-1.28/bin/tar
No uhc found
building
Building time-recurrence-0.9.2...
Preprocessing library time-recurrence-0.9.2...
[ 1 of 15] Compiling Data.Time.Recurrence.AndThen ( src/Data/Time/Recurrence/AndThen.hs, dist/build/Data/Time/Recurrence/AndThen.o )
[ 2 of 15] Compiling Data.Time.Calendar.WeekDay ( src/Data/Time/Calendar/WeekDay.hs, dist/build/Data/Time/Calendar/WeekDay.o )
[ 3 of 15] Compiling Data.Time.Moment.Private ( src/Data/Time/Moment/Private.hs, dist/build/Data/Time/Moment/Private.o )
[ 4 of 15] Compiling Data.Time.Moment.Interval ( src/Data/Time/Moment/Interval.hs, dist/build/Data/Time/Moment/Interval.o )
[ 5 of 15] Compiling Data.Time.Moment.StartOfWeek ( src/Data/Time/Moment/StartOfWeek.hs, dist/build/Data/Time/Moment/StartOfWeek.o )
[ 6 of 15] Compiling Data.Time.Calendar.Month ( src/Data/Time/Calendar/Month.hs, dist/build/Data/Time/Calendar/Month.o )

src/Data/Time/Calendar/Month.hs:29:16: Warning: Tab character

src/Data/Time/Calendar/Month.hs:30:16: Warning: Tab character
[ 7 of 15] Compiling Data.Time.CalendarTime.CalendarTime ( src/Data/Time/CalendarTime/CalendarTime.hs, dist/build/Data/Time/CalendarTime/CalendarTime.o )
[ 8 of 15] Compiling Data.Time.CalendarTime ( src/Data/Time/CalendarTime.hs, dist/build/Data/Time/CalendarTime.o )
[ 9 of 15] Compiling Data.Time.Moment.Moment ( src/Data/Time/Moment/Moment.hs, dist/build/Data/Time/Moment/Moment.o )
[10 of 15] Compiling Data.Time.Moment.FutureMoments ( src/Data/Time/Moment/FutureMoments.hs, dist/build/Data/Time/Moment/FutureMoments.o )
[11 of 15] Compiling Data.Time.Moment ( src/Data/Time/Moment.hs, dist/build/Data/Time/Moment.o )
[12 of 15] Compiling Data.Time.Moment.UTC ( src/Data/Time/Moment/UTC.hs, dist/build/Data/Time/Moment/UTC.o )
[13 of 15] Compiling Data.Time.Recurrence.ScheduleDetails ( src/Data/Time/Recurrence/ScheduleDetails.hs, dist/build/Data/Time/Recurrence/ScheduleDetails.o )
[14 of 15] Compiling Data.Time.Recurrence.Schedule ( src/Data/Time/Recurrence/Schedule.hs, dist/build/Data/Time/Recurrence/Schedule.o )
[15 of 15] Compiling Data.Time.Recurrence ( src/Data/Time/Recurrence.hs, dist/build/Data/Time/Recurrence.o )
In-place registering time-recurrence-0.9.2...
Preprocessing test suite 'test-time-recurrence' for time-recurrence-0.9.2...
[ 1 of 16] Compiling Data.Time.Recurrence.AndThen ( src/Data/Time/Recurrence/AndThen.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Recurrence/AndThen.dyn_o )
[ 2 of 16] Compiling Data.Time.Calendar.WeekDay ( src/Data/Time/Calendar/WeekDay.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Calendar/WeekDay.dyn_o )
[ 3 of 16] Compiling Data.Time.Moment.Private ( src/Data/Time/Moment/Private.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment/Private.dyn_o )
[ 4 of 16] Compiling Data.Time.Moment.Interval ( src/Data/Time/Moment/Interval.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment/Interval.dyn_o )
[ 5 of 16] Compiling Data.Time.Moment.StartOfWeek ( src/Data/Time/Moment/StartOfWeek.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment/StartOfWeek.dyn_o )
[ 6 of 16] Compiling Data.Time.Calendar.Month ( src/Data/Time/Calendar/Month.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Calendar/Month.dyn_o )

src/Data/Time/Calendar/Month.hs:29:16: Warning: Tab character

src/Data/Time/Calendar/Month.hs:30:16: Warning: Tab character
[ 7 of 16] Compiling Data.Time.CalendarTime.CalendarTime ( src/Data/Time/CalendarTime/CalendarTime.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/CalendarTime/CalendarTime.dyn_o )
[ 8 of 16] Compiling Data.Time.CalendarTime ( src/Data/Time/CalendarTime.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/CalendarTime.dyn_o )
[ 9 of 16] Compiling Data.Time.Moment.Moment ( src/Data/Time/Moment/Moment.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment/Moment.dyn_o )
[10 of 16] Compiling Data.Time.Moment.UTC ( src/Data/Time/Moment/UTC.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment/UTC.dyn_o )
[11 of 16] Compiling Data.Time.Moment.FutureMoments ( src/Data/Time/Moment/FutureMoments.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment/FutureMoments.dyn_o )
[12 of 16] Compiling Data.Time.Moment ( src/Data/Time/Moment.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Moment.dyn_o )
[13 of 16] Compiling Data.Time.Recurrence.ScheduleDetails ( src/Data/Time/Recurrence/ScheduleDetails.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Recurrence/ScheduleDetails.dyn_o )
[14 of 16] Compiling Data.Time.Recurrence.Schedule ( src/Data/Time/Recurrence/Schedule.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Recurrence/Schedule.dyn_o )
[15 of 16] Compiling Data.Time.Recurrence ( src/Data/Time/Recurrence.hs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Data/Time/Recurrence.dyn_o )
[16 of 16] Compiling Main             ( tests/Tests.lhs, dist/build/test-time-recurrence/test-time-recurrence-tmp/Main.dyn_o )

tests/Tests.lhs:30:28:
    Ambiguous occurrence ‘defaultTimeLocale’
    It could refer to either ‘System.Locale.defaultTimeLocale’,
                             imported from ‘System.Locale’ at tests/Tests.lhs:16:25-41
                          or ‘Data.Time.defaultTimeLocale’,
                             imported from ‘Data.Time’ at tests/Tests.lhs:17:3-18
                             (and originally defined in ‘time-1.5.0.1:Data.Time.Format.Locale’)

tests/Tests.lhs:30:46:
    Ambiguous occurrence ‘rfc822DateFormat’
    It could refer to either ‘System.Locale.rfc822DateFormat’,
                             imported from ‘System.Locale’ at tests/Tests.lhs:16:44-59
                          or ‘Data.Time.rfc822DateFormat’,
                             imported from ‘Data.Time’ at tests/Tests.lhs:17:3-18
                             (and originally defined in ‘time-1.5.0.1:Data.Time.Format.Locale’)
builder for ‘/nix/store/qr6n1g9x5819l56mq9cnxz46nzs517ny-time-recurrence-0.9.2.drv’ failed with exit code 1
error: build of ‘/nix/store/qr6n1g9x5819l56mq9cnxz46nzs517ny-time-recurrence-0.9.2.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
Since the tests are clearly not passing, is this considered a problem with the configure stage of nixpkgs not respecting the cabal flag, or with the upstream package?

Charles

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11582
