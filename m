From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.nodeenv: add setuptools to propagatedBuildInputs
Date: Wed, 27 May 2020 10:05:57 +0000
Message-ID: <89010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89010
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Was working on https://github.com/NixOS/nixpkgs/pull/88456 and found that nodeenv doesn't work, that PR is a fix proposed by @FRidh in https://github.com/NixOS/nixpkgs/pull/88456#issuecomment-633957718

Problem:
```
❯ nodeenv
Traceback (most recent call last):
  File "/nix/store/li46lf445jpcj451c5rq6pd5hhj4frg3-python3.7-nodeenv-1.3.3/bin/.nodeenv-wrapped", line 6, in <module>
    from nodeenv import main
  File "/nix/store/li46lf445jpcj451c5rq6pd5hhj4frg3-python3.7-nodeenv-1.3.3/lib/python3.7/site-packages/nodeenv.py", line 43, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'

```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89010
base-commit: 3f690bfcd4adde6dd0733c2d9f8f4d61e09dfc60
