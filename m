From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pyslurm: remove version check
Date: Fri, 08 Feb 2019 18:23:32 +0000
Message-ID: <55455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55455
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`pythonPackages.pyslurm` has a check for the version of `slurm` to see if they are compatible. This prevents maintainers from bumping `slurm`.

If we look at a typical upstream version bump, it looks like:
https://github.com/PySlurm/pyslurm/commit/9477102dbcdd31d1fe674ff83b2131dccead7f9c
Nothing is changed other than the hardcoded max version. So, I think, we should take a more optimistic approach and make the check non-fatal.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @markuskowa as slurm maintainer
cc @giovtorres as pyslurm upstream
this unblocks #55145

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55455
base-commit: 3b72c44663858f9b320fea626582ea03fe8a6040
