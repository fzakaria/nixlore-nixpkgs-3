From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] docker-machine-xhyve: enable and fix lib9p file sharing
Date: Tue, 10 Dec 2019 11:27:07 +0000
Message-ID: <75432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75432
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

I wanted to run a docker-machine VM based on the xyhve hypervisor (which uses the built-in hypervisor in macOS). However, the currently packaged version did not support file system sharing, so I enabled `lib9p`. I then figured out that it is currently broken and my [upstream pull request](https://github.com/machine-drivers/docker-machine-driver-xhyve/pull/225) is pending.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @periklis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75432
base-commit: 10f8656f8f9ba70172b87627f17e4991cf3a1b07
