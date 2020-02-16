From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinyprog: fix pkg_resources crash
Date: Sun, 16 Feb 2020 18:00:16 +0000
Message-ID: <80281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80281
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Before this change, running tinyprog would always result in the error
```
Traceback (most recent call last):
  File "/nix/store/zn8djv3qzz0pxpf19agjnsi5319xz13w-tinyprog-1.0.24.dev114+g97f6353/bin/.tinyprog-wrapped", line 6, in <module>
    from tinyprog.__main__ import main
  File "/nix/store/zn8djv3qzz0pxpf19agjnsi5319xz13w-tinyprog-1.0.24.dev114+g97f6353/lib/python3.7/site-packages/tinyprog/__init__.py", line 8, in <module>
    from pkg_resources import get_distribution, DistributionNotFound
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done
Add `setuptools` to `propagatedBuildInputs`, fixing this error.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80281
base-commit: 3990b914c34e9e4503ebdea71e241f91e3bc788c
