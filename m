From: "nougad" <nougad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 07 Nov 2013 14:07:23 +0000
Message-ID: <1157.c27966401@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27966401
X-GitHub-Login: nougad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I give up. I switch back to homebrew. Nix is not made for osx.

I tried the following combinations:

build `nix-env -i ghc-7.6.3`

symlink: : `cd /; sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer .`
xcodebuild: in `pkgs/build-support/native-darwin-cctools-wrapper/default.nix`
- unpatched
  -> `ld: -rpath can only be used when targeting Mac OS X 10.5 or later`
- patch da09c4043 `export MACOSX_DEPLOYMENT_TARGET=10.5`
  -> `ld: -rpath can only be used when creating a dynamic final linked image`
- patch da09c4043 + 10.9 `export MACOSX_DEPLOYMENT_TARGET=10.9`
  -> `ld: -rpath can only be used when creating a dynamic final linked image`
- patch 9929a94c4 `--with-macosx-deployment-target=10.5`
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... configure: error: Unknown deployment target 10.5`
  -> `ld: -rpath can only be used when creating a dynamic final linked image`
- patch 9929a94c4 + 10.9 `--with-macosx-deployment-target=10.9`
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... configure: error: Unknown deployment target 10.9`
  -> `ld: -rpath can only be used when creating a dynamic final linked image`
- patch 9929a94c4 + 10.9 + symlink
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... 10.9 (/Developer/SDKs/MacOSX10.9.sdk)`
  -> `ld: -rpath can only be used when creating a dynamic final linked image`
- patch 9929a94c4 + 10.9 + symlink + (da09c4043 + 10.9)
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... 10.9 (/Developer/SDKs/MacOSX10.9.sdk)`
  -> `ld: -rpath can only be used when creating a dynamic final linked image`
- patch 5078ac97d + symlink
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... none`
  -> `ld: -rpath can only be used when targeting Mac OS X 10.5 or later`
- patch 5078ac97d + (9929a94c4 + 10.9) + symlink
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... none`
  -> `ld: -rpath can only be used when targeting Mac OS X 10.5 or later`
- patch 5078ac97d + (da09c4043 + 10.9) + symlink
  -> `checking XCode version... ./configure: line 3990: xcodebuild: command not found`
  -> `checking Mac OS X deployment target... none`
  -> `ld: -rpath can only be used when targeting Mac OS X 10.5 or later`
- (da09c4043 + 10.9) + symlink + xcodebuild
- (patch 9929a94c4 + 10.9) + symlink + (da09c4043 + 10.9) + xcodebuild

But to change native-darwin-cctools-wrapper I needed to delete my complete `/nix/store` (it was only for testing purpose). But after install whole nix from scratch I'm not able anymore to build `gmp-4.3.2` required for ghc:

```
creating t-sub
make[4]: Leaving directory `/private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-gmp-4.3.2.drv-0/gmp-4.3.2/tests'
make  check-TESTS
make[4]: Entering directory `/private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-gmp-4.3.2.drv-0/gmp-4.3.2/tests'
building check-TESTS
/bin/sh: line 4: 14535 Segmentation fault: 11  ${dir}$tst
FAIL: t-bswap
PASS: t-constants
PASS: t-count_zeros
PASS: t-gmpmax
PASS: t-hightomask
PASS: t-modlinv
/bin/sh: line 4: 14646 Segmentation fault: 11  ${dir}$tst
FAIL: t-popc
PASS: t-parity
PASS: t-sub
====================================
2 of 9 tests failed
Please report to gmp-bugs@gmplib.org
====================================
make[4]: *** [check-TESTS] Error 1
make[4]: Leaving directory `/private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-gmp-4.3.2.drv-0/gmp-4.3.2/tests'
make[3]: *** [check-am] Error 2
make[3]: Leaving directory `/private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-gmp-4.3.2.drv-0/gmp-4.3.2/tests'
make[2]: *** [check-recursive] Error 1
make[2]: Leaving directory `/private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-gmp-4.3.2.drv-0/gmp-4.3.2/tests'
make[1]: *** [check-recursive] Error 1
make[1]: Leaving directory `/private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-gmp-4.3.2.drv-0/gmp-4.3.2'
make: *** [check] Error 2
builder for `/nix/store/lk2b83ain5g17yiqx36yrrc5zicmwss8-gmp-4.3.2.drv' failed with exit code 2
cannot build derivation `/nix/store/5am5zlpnv46wiqwazc879sb6s51a70j5-ghc-7.0.4-binary.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/rywbrhrvvzpr1pzrkd39h82iv4s7zjjn-ghc-7.6.3.drv': 1 dependencies couldn't be built
error: build of `/nix/store/rywbrhrvvzpr1pzrkd39h82iv4s7zjjn-ghc-7.6.3.drv' failed
```

So I can't test the last two combinations with enabled xcodebuild.
