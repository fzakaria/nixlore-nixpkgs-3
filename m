From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.opt-einsum: 2.3.2 -> 3.0.1
Date: Sun, 29 Sep 2019 05:13:11 +0000
Message-ID: <69967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69967
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
saw it was broken, fixed the build, then bumped the python3 version as v3+ dropped support for python2

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

pyro-ppl package is broken due to pytorch being broken on master. Which is being addressed #69947
```
[0 built (2 failed), 0.0 MiB DL]
error: build of '/nix/store/9l85dy86fczxyfpw08nhl50m85ny4kaa-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69967
2 package failed to build:
python27Packages.pyro-ppl python37Packages.pyro-ppl

2 package were build:
python27Packages.opt-einsum python37Packages.opt-einsum
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69967
base-commit: 9602e5d58b27a19d72d57726014d6bcbc8296022
