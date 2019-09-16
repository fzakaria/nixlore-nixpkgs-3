From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Mon, 16 Sep 2019 12:50:36 +0000
Message-ID: <68895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openvswitch` depends on both build and host `openssl`. Both must be overridden in `all-packages.nix`. I propose the following:
```nix
openvswitch = callPackage ../os-specific/linux/openvswitch {   
  openssl = __splicedPackages.openssl_1_0_2;
};
```
However, `__splicedPackages` is not used in this way anywhere else in nixpkgs.

A discussion of this sort of case can be found here: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-434806509.

###### Motivation for this change

Fixes cross-compilation for `openvswitch`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68895
base-commit: 054f01ee1ba7ea86f8442b7dcc9d99b8aece5427
