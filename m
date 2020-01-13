From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Mon, 13 Jan 2020 19:54:54 +0000
Message-ID: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In the current state, it is not possible to easily use the Gitlab Container-Registry on NixOS like the rest of Gitlab. Documentation on how to configure it is very rare. To ease the configuration for future Gitlab users on NixOS I implemented most of the required options and serivces into the Gitlab service. The only thing that has to be done manually is the root certificate generation.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

- [x] Not mentioned in the template: I tested this inside a VM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77639
base-commit: 60d72d12dea298599f497865fa83b5188ff7e467
