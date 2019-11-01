From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.solo-python: 0.0.15 -> 0.0.18
Date: Fri, 01 Nov 2019 16:34:40 +0000
Message-ID: <72449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
while doing #72445, noticed this was out of date

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

python3.8 version is broken by pyfakefs being broken
```
builder for '/nix/store/vkcl9ymxif4j8zrijc7vwanhxjhw4xl2-python3.8-pyfakefs-3.6.1.drv' failed with exit code 1; last 10 log lines:
  ----------------------------------------------------------------------
  Traceback (most recent call last):
    File "/build/pyfakefs-3.6.1/pyfakefs/tests/fake_filesystem_shutil_test.py", line 263, in test_copytree_src_is_file
      self.assertRaises(OSError,
  AssertionError: OSError not raised by copytree

  ----------------------------------------------------------------------
  Ran 1853 tests in 4.219s

  FAILED (failures=1, errors=8, skipped=717, expected failures=2)
cannot build derivation '/nix/store/wpgdr6xvvkv9kp7n7c1hk3k8kzxcr8cm-python3.8-fido2-0.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nmwhwbra1pf8plv54h4kqymrwyfikg05-python3.8-solo-python-0.0.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w396yxh764mix1kpk7sd1dl4dp2brpa8-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 6 copied (0.9 MiB), 0.2 MiB DL]
error: build of '/nix/store/w396yxh764mix1kpk7sd1dl4dp2brpa8-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72449
1 package failed to build:
python38Packages.solo-python

1 package were build:
python37Packages.solo-python
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72449
base-commit: 5524f4df0daa7e71cb94fd554af67b736361dca2
