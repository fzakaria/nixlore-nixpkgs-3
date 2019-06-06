From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] pythonPackages.azure-cli-core: init at 2.0.66
Date: Thu, 06 Jun 2019 00:57:26 +0000
Message-ID: <62746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62746
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Lay the groundwork for [azure-cli repo](https://github.com/Azure/azure-cli), which is the "new azure cli standard". Also know as "azure cli 2.0".

The azure-cli package will have to wait for #60435 to be merged. And then nix will have modern support for azure :) (at least cli, nixops will be later)

Separate from #60435

Works with python2, python3.6 and python3.7. Unfortunately contextvars is needed for one of the dependencies (msrest) so it's broken on python3.5.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
$ nix path-info -Sh /nix/store/fsdvfxzz6bwgdvzdhnziw5rjnpjjr896-python3.6-azure-cli-core-2.0.66
/nix/store/fsdvfxzz6bwgdvzdhnziw5rjnpjjr896-python3.6-azure-cli-core-2.0.66      135.5M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62746
base-commit: e44fdaa9c2a743a76e83d4521d97461a6f1d6a75
