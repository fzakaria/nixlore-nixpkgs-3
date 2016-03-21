From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] htop: fix build on darwin
Date: Mon, 21 Mar 2016 19:15:48 +0000
Message-ID: <14108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14108
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow htop to build on OS X, was missing IOKit dependency so added that to build inputs. Shouldn't impact any NixOS/Linux builds but didn't technically test that.

Existing master fails with this message without these changes:
```
/nix/store/j1c9nla822s2cn9h4r5hizyijix8n3rm-CF-osx-10.9.5/Library/Frameworks/CoreFoundation.framework/Headers/CFXMLParser.h:262:116: warning: must specify at least one argument for '...' parameter of variadic macro [-Wgnu-zero-variadic-macro-arguments]
CFDataRef CFXMLTreeCreateXMLData(CFAllocatorRef allocator, CFXMLTreeRef xmlTree) CF_DEPRECATED(10_0, 10_8, 2_0, 6_0);
                                                                                                                   ^
/Nix/store/j1c9nla822s2cn9h4r5hizyijix8n3rm-CF-osx-10.9.5/Library/Frameworks/CoreFoundation.framework/Headers/CFAvailability.h:121:9: note: macro 'CF_DEPRECATED' defined here
#define CF_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep, ...) __attribute__((availability(macosx,__NSi_##_macIntro __NSd_##_macDep,message="" __VA_ARGS__)))
        ^
darwin/Battery.c:6:10: fatal error: 'IOKit/ps/IOPowerSources.h' file not found
#include <IOKit/ps/IOPowerSources.h>
         ^
41 warnings and 1 error generated.
Makefile:1517: recipe for target 'darwin/htop-Battery.o' failed
make[1]: *** [darwin/htop-Battery.o] Error 1
make[1]: Leaving directory '/private/var/folders/2y/9y9d_x9s5wd6_9822sj3x3zh000c8w/T/nix-build-htop-2.0.1.drv-0/htop-2.0.1'
Makefile:522: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/lglvpirjr3p4bn150ciardaxvlnzff0h-htop-2.0.1.drv’ failed with exit code 2
error: build of ‘/nix/store/lglvpirjr3p4bn150ciardaxvlnzff0h-htop-2.0.1.drv’ failed
```
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)

Does this even apply to OS X? I can't build most things on OS X in a chroot and didn't get far:
```
$ nix-build --option build-use-chroot true 
error: assertion failed at /Users/mitch/src/github.com/NixOS/nixpkgs/pkgs/games/adom/default.nix:4:1
```
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14108
base-commit: 74f04dc83c016386ef87c0b82b91fa42780192a0
