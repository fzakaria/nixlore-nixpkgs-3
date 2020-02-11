From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/supybot: switch to python3, enable systemd sandboxing, add option for installing plugins
Date: Tue, 11 Feb 2020 18:10:45 +0000
Message-ID: <79851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79851
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds several enhancements to the `supybot` module:
* switch to python3
* move default state directory under `/var/lib` where it belongs
* enable systemd sandboxing options
* add options for declaratively installing plugins and their python dependencies
* use tmpfiles for stateDir management

###### Motivation for this change

* upstream doesn't list python2.7 as supported
* sandboxing is desirable for network service processing input from untrusted sources using various third-party plugins

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79851
base-commit: 3355e8d1ca1e6e414d5ef64da02fa5728f873e17
