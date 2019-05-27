From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scalapack: Increase individual test timeout to prevent hydra failures
Date: Mon, 27 May 2019 18:18:11 +0000
Message-ID: <62128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62128
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Build occasionally failed (see https://hydra.nixos.org/job/nixpkgs/trunk/scalapack.x86_64-linux/all?page=1) due to individual tests timing out:
```
95/96 Test #93: xcheevr ..........................***Timeout 1500.05 sec

[...]

95% tests passed, 5 tests failed out of 96

Total Test time (real) = 4836.54 sec

The following tests FAILED:
         44 - xdllt (Timeout)
         45 - xcllt (Timeout)
         91 - xssyevr (Timeout)
         92 - xdsyevr (Timeout)
         93 - xcheevr (Timeout)
Errors while running CTest
make: *** [Makefile:141: test] Error 8
builder for '/nix/store/kszycfkp7aimpxx8j9kr3lgk3iiwb5sj-scalapack-2.0.2.drv' failed with exit code 2
```
As I found out through http://icl.cs.utk.edu/lapack-forum/viewtopic.php?t=4861, this 1500s timeout is built into cmake itself and can only be overwritten globally by passing `--timeout` to ctest, which is what this PR does with a value of 10000s.

An alternative would be to just disable the tests, which might be desirable, because they take ~1h20 to run, in comparison to the ~10 minutes of the build itself! Honestly this is a huge waste of build power, and I doubt the tests will ever give us a failure anyways.

Ping @costrouc @markuskowa

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62128
base-commit: ea061fd71dfb338e0023c6e76dc90f4e2b436466
