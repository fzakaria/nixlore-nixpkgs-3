From: "matix2267" <matix2267@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vim_customizable: Include manpages in the output
Date: Sun, 24 Feb 2019 04:22:57 +0000
Message-ID: <56277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56277
X-GitHub-Login: matix2267
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #24691.
Rebased fix from #26111, resolved conflicts, addressed review comments from that pull request.

###### Things done
Tested the following configurations:
1. `vim_configurable.customize { name = "vimx"; }`
2. `vim_configurable.customize { wrapGui = true; wrapManual = false; name = "vim"; vimExecutableName = "vimb"; gvimExecutableName = "gvimc"; }`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56277
base-commit: 9001a4eb6241a6a2e50faaf3708fdc594050dd68
