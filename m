From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 11:38:53 +0000
Message-ID: <28635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to add the D programming language compiler ldc to nixpkgs.

###### Things done
- DMD wasn't building on Linux anymore because the default compiler was switched from gcc5 to gcc6 and the bootstrap compiler doesn't seem to build with that version anymore.
Fixed by using gcc5 for the bootstrap compiler only on Linux.

- dtools rdmd test wasn't successful anymore because std.stdiobase isn't available anymore.

- Added ldc package which fulfills it's testsuite (except cppa.d test of dmd-testsuite because it doesn't work for now)

- Added dmd-testsuite run to dmd compiler as an additional test. (except cppa.d test because it doesn't work for now)

- Fixed Foundation framework in apple_sdk. (see also https://github.com/NixOS/nixpkgs/issues/13778)
The dmd testsuite uses this on OSX and it complained about not finding the header file:

>  ... runnable/testmodule.d          ()
> runnable/extra-files/objc_objc_msgSend.m:1:9: fatal error: 'Foundation/Foundation.h' file not found
> #import <Foundation/Foundation.h>
>         ^~~~~~~~~~~~~~~~~~~~~~~~~
> 1 error generated.
> failed to execute 'clang -m64 -c runnable/extra-files/objc_objc_msgSend.m -o test_results/runnable/objc_objc_msgSend.m.o'
> make[1]: *** [Makefile:152: test_results/runnable/objc_objc_msgSend.d.out] Error 1

---

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28635
base-commit: ca1ea6997280ca398f928725e1b78c16d55c45dc
