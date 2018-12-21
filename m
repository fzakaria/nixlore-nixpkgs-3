From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.sh: fix tests on Python 3.7
Date: Fri, 21 Dec 2018 05:10:39 +0000
Message-ID: <52607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52607
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some new Unicode related issue introduced by Python 3.7, which causes a test to fail. I attempted to fix it using `glibcLocales` and `LC_ALL=en_US.UTF-8`, but this did not work.

Python 3.7 has some [Unicode related changes](https://docs.python.org/3.7/whatsnew/3.7.html#pep-538-legacy-c-locale-coercion), but I don't see how they would cause this problem.

I have been unable to reproduce this error outside of the Nix build, which indicates that this probably won't cause issues for users.

Here is the error message:
```
======================================================================
ERROR: test_unicode_path (test.MiscTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/sh-1.12.14/test.py", line 2787, in test_unicode_path
    running = cmd()
  File "/build/sh-1.12.14/sh.py", line 1427, in __call__
    return RunningCommand(cmd, call_args, stdin, stdout, stderr)
  File "/build/sh-1.12.14/sh.py", line 774, in __init__
    self.wait()
  File "/build/sh-1.12.14/sh.py", line 792, in wait
    self.handle_command_exit_code(exit_code)
  File "/build/sh-1.12.14/sh.py", line 815, in handle_command_exit_code
    raise exc
sh.ErrorReturnCode_255:

  RAN: /build/字rkwbp4f1

  STDOUT:


  STDERR:


----------------------------------------------------------------------
Ran 156 tests in 44.088s

FAILED (errors=1, skipped=1)
```
###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52607
base-commit: 62aea9510c81ca85a500b1814e7f978c3285fb7f
