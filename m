From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pydocstyle: 2.1.1 -> 4.0.1
Date: Thu, 21 Nov 2019 23:52:36 +0000
Message-ID: <73889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73889
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was horribly out of date

froze 2.1.1 for python2, bumped python3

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

python3.8 failures are due to python38Packages.rope being broken upstream.
```
[12 built (2 failed), 234 copied (399.1 MiB), 76.3 MiB DL]
error: build of '/nix/store/bbp1jd411v4yyszmk3ydk2k5bqj3v678-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73889
4 package failed to build:
python38Packages.pyls-black python38Packages.pyls-isort python38Packages.pyls-mypy python38Packages.python-language-server

13 package were built:
esphome esptool python37Packages.flake8-import-order python37Packages.pydocstyle python37Packages.pylama python37Packages.pyls-black python37Packages.pyls-isort python37Packages.pyls-mypy python37Packages.python-language-server python38Packages.flake8-import-order python38Packages.pydocstyle python38Packages.pylama todoman
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73889
base-commit: 0afae5c14b21b9eb0704e7c1a7c32daa743c5f54
