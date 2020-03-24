From: "savoisn" <savoisn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-sam-cli: update cookiecutter version to 1.7.0 since 1.6.0 doesn't exists anymore
Date: Tue, 24 Mar 2020 18:34:55 +0000
Message-ID: <83308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83308
X-GitHub-Login: savoisn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Repairing aws-sam-cli installation.
Current nix package reference cookiecutter version 1.6.0 that's doesn't exist. 1.7.0 is now the only dependency.
It fixes the package for me
Tested it with

nix-env -f path/to/forked/pkgs -i aws-sam-cli

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83308
base-commit: d0cb0cc7c99cdd34426fedb7c354321ebae86505
