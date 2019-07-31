From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/xonsh: Use the package specified in the package option
Date: Wed, 31 Jul 2019 23:33:50 +0000
Message-ID: <65702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65702
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, NixOS has a `config.programs.xonsh.package` option, but it does not do anything. This patch uses the package specified in the option instead of the default xonsh with no extra options.

There are still several improvements I may make over time, such as allowing xonsh to be used as a login shell or adding an option for extra Python packages, but I'm still working on those and it will have to come into a new pull request

###### Things done
Replace `pkgs.xonsh` with `cfg.package` in NixOS's xonsh module

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
There don't seem to be maintainers listed in this module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65702
base-commit: 06183c2a27e4374eb5f1a7a7abbb1bd96a63e156
