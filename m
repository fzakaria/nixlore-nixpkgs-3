From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Packaging several async python web libraries / databases connectors
Date: Sun, 29 Dec 2019 18:26:35 +0000
Message-ID: <76652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76652
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much work was done in this PR to ensure that fastapi,starlette,pydantic and all new packages have all tests enabled. Previously simple tests were performed (e.g. imports work). Also moved all new/refactored derivations to use github (in my opinion after submitting many many PRs to nixpkgs repositories are better than pypi) one but not all of the reasons is that authors typically exclude tests from the pypi release.

All packages have full test suite enabled.  Thus going forward we should have great certainty that they are not broken. starlette was reverted from 0.12.13 -> 0.12.9 since it's only dependent package `fastapi` pins on this exact version (it is broken with newer versions). Hopefully we can remove this pin soon.

###### Motivation for this change

These are some great core async libraries to have available for web development.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76652
base-commit: af2eaec41a18ca30c38512dd1e6de8fa8107f7e4
