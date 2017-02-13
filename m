From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.matplotlib: fix build on macOS
Date: Mon, 13 Feb 2017 13:46:31 +0000
Message-ID: <22741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22741
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

since #22003 i cannot build this package on mac os-
```
building 'matplotlib.backends._macosx' extension
clang -I. -I/nix/store/gdfw5cmrc78qka1a985iawdqb3ampral-python-2.7.13/include/python2.7 -c src/_macosx.m -o build/temp.macosx-10.10-x86_64-2.7/src/_macosx.o
src/_macosx.m:1:10: fatal error: 'Cocoa/Cocoa.h' file not found
#include <Cocoa/Cocoa.h>
         ^
1 error generated.
error: command 'clang' failed with exit status 1
builder for ‘/nix/store/cjhdsgcj02yip5bdyxnrgpcfljq9rdgb-python2.7-matplotlib-2.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/cjhdsgcj02yip5bdyxnrgpcfljq9rdgb-python2.7-matplotlib-2.0.0.drv’ failed
```
this change re-adds Cocoa and package now builds on macos

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22741
base-commit: 5d00edcf4f018d80dbed9e55e431d2054faf7078
