From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassxc: fix darwin build
Date: Sat, 04 Jan 2020 01:55:27 +0000
Message-ID: <76919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76919
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR allows keepassxc to build on macOS.

- Removed the unnecessary libmicrohttpd dependency, which doesn't build on macOS. KeepassXC removed this dependency in 2.1.2.
- Fixed a compiler error related to the Touch ID feature by adding a dependency on the LocalAuthentication framework. Compiler error that was fixed:
```
[ 64%] Building CXX object src/CMakeFiles/keepassx_core.dir/keys/drivers/YubiKey.cpp.o
[ 64%] Building CXX object src/CMakeFiles/keepassx_core.dir/touchid/TouchID.mm.o
/private/var/folders/qx/jwzr4j413sj76yplz7xqx22h0000gn/T/nix-build-keepassxc-2.5.1.drv-0/source/src/touchid/TouchID.mm:11:10: fatal error: 'LocalAuthentication/LocalAuthentication.h' file not found
#include <LocalAuthentication/LocalAuthentication.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:2065: src/CMakeFiles/keepassx_core.dir/touchid/TouchID.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:641: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/a7wrkjifshgxjls99gj344yvi3rwvfzm-keepassxc-2.5.1.drv' failed with exit code 2
error: build of '/nix/store/a7wrkjifshgxjls99gj344yvi3rwvfzm-keepassxc-2.5.1.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jonafato

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76919
base-commit: 81179a4d5615c11369a697151501027ef84e12d2
