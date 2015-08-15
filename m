From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.0.5 -> 2.1.1
Date: Sat, 15 Aug 2015 06:46:11 +0000
Message-ID: <9252.c131310834@nixpkgs.nixlore.dev>
In-Reply-To: <9252@nixpkgs.nixlore.dev>
References: <9252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9252#issuecomment-131310834
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Must have made a mistake. I ran it again but now with the doCheck flag removed and all was fine.

## 

Edit

Apparently no tests are run by default?

With `doCheck = true` I get the following output. Therefore I put it back to `doCheck = false`

```
Making all in tests
make[1]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/tests'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/tests'
make[1]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1'
rm -f audacity
cp src/audacity audacity
[ -e plug-ins ] || ln -s ./plug-ins
[ -e nyquist ] || ln -s ./nyquist
[ -e locale ] || ln -s po locale
make[1]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1'
running tests
check flags: SHELL=/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash    
Making check in help
make[1]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/help'
make[1]: Nothing to be done for 'check'.
make[1]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/help'
Making check in images
make[1]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/images'
make[1]: Nothing to be done for 'check'.
make[1]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/images'
Making check in lib-src
make[1]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src'
Making check in FileDialog
make[2]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src/FileDialog'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src/FileDialog'
Making check in libnyquist
make[2]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src/libnyquist'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src/libnyquist'
Making check in portaudio-v19
make[2]: Entering directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src/portaudio-v19'
make[2]: *** No rule to make target 'check'.  Stop.
make[2]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src/portaudio-v19'
Makefile:999: recipe for target 'check-recursive' failed
make[1]: *** [check-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-audacity-2.1.1.drv-0/audacity-Audacity-2.1.1/lib-src'
Makefile:716: recipe for target 'check-recursive' failed
make: *** [check-recursive] Error 1
builder for ‘/nix/store/p877m9dq1fnf8isdj17w6k7fbarbcz2y-audacity-2.1.1.drv’ failed with exit code 2
error: build of ‘/nix/store/p877m9dq1fnf8isdj17w6k7fbarbcz2y-audacity-2.1.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
