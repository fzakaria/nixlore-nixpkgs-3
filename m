From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pantalaimon: init at 0.4
Date: Wed, 22 Jan 2020 01:09:28 +0000
Message-ID: <78226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78226
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Packaging pantalaimon :)

###### Things done

Straightforward packaging, nothing out of the ordinary. All dependencies were available.

One thing of note, though: during nixpkgs-review I received this seemingly unrelated error while testing asynctest with python3.8. Not sure what that is about?:

```
builder for '/nix/store/19rjmv99i3w4n6bsc8v2wmx2g18qqjsn-python3.8-asynctest-0.13.0.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/r9zas1x2nv9bn505hq6323171f5ik5ad-python3-3.8.1/lib/python3.8/asyncio/base_events.py", line 612, in run_until_complete
      return future.result()
    File "/build/asynctest-0.13.0/test/test_mock.py", line 1934, in tester
      self.assertFalse(fut.result())
  AssertionError: True is not false
  
  ----------------------------------------------------------------------
  Ran 219 tests in 0.530s
  
  FAILED (failures=6)
```

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` **failed for python3.8, see above** 
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78226
base-commit: d8cb4ed910cecad75d788f34edc7df9af03a397f
