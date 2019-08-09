From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plan9port: use C compiler from Nix
Date: Fri, 09 Aug 2019 21:32:33 +0000
Message-ID: <66404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66404
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install script was escaping the Nix environment on Mac OS by using `xcrun -sdk macos clang` as its C compiler.  Using the Nix compiler required declaring the necessary frameworks as inputs and patching build scripts to assume MacOS 10.12 (and not try to detect).

So cached derivations prior to this would probably not work on all intended target machines.

This *should* also fix installCheck on Darwin on Hydra.

Other minor fixes:

* Disable parallel building due to a race with a missing y.tab.h
* Use NIX_CFLAGS_COMPILE/NIX_LDFLAGS instead of trying to synthesize something like them.
* X11 dependencies aren't used on Darwin when the windowing system is correctly detected

###### Motivation for this change

Making the Mac plan9port pure.  On Darwin, the package now builds with correct clang 7
instead of Apple's clang 10.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

| System | Before      | After       | Delta        |
| ------ | ----------- | ----------- | ------------ |
| Mac OS | 215,153,296 | 885,944,392 | +670,791,096 |
| NixOS  | 454,124,224 | 488,735,616 | +34,611,392  |

###### Notify maintainers

cc @AndersonTorres @bbarker @ftrvxmtrx @kovirobi (and @alyssais)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66404
base-commit: 62509f72cf143fcce09b02e6828ddb96503f7c18
