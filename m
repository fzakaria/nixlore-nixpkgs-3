From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.flit: fix tests and packaging
Date: Thu, 26 Sep 2019 15:57:58 +0000
Message-ID: <69546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Noticed during #69433 that we couldn't build a flit package because this package was broken.

For one of the tests, it uses `str(exception)` which isn't compatible with pytest5

For the flit setup-hook, i needed to add `runHook` before calling the hooks, otherwise they failed if someone actually used them (e.g. python3Packages.bash_kernel)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @zimbatm (python3Packages.bash_kernel got fixed)
```
$ nix build -f . python3Packages.flit python35Packages.flit python36Packages.flit
[43 built, 127 copied (211.5 MiB), 74.5 MiB DL]
```
nix-review failed on creating the nix-shell "env", because it tried to execute the flitBuildHook
```
[7 built (1 failed), 20 copied (12.0 MiB), 7.7 MiB DL]
error: build of '/nix/store/p6qdqk77nd6qappspfrz658lq61lm32b-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69546
3 package were build:
python37Packages.bash_kernel python37Packages.flit python37Packages.flitBuildHook
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69546
base-commit: a741510cd667e15a039e3adb34060c429716af4a
