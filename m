From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.tensorflow: fix build with CUDA
Date: Thu, 26 Sep 2019 11:39:11 +0000
Message-ID: <69509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69509
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Tensorflow package fails to build for two reasons:

1. The hash for Tensorflow with CUDA support mismatches.
2. With GCC 8, the build fails with the following error:
```
/nix/store/b2svf6rl14n8yvfzb6r1yl8snbz1mblp-cudatoolkit-10.0.130-merged/bin/..//include/crt/host_config.h:129:2:
error: #error -- unsupported GNU version! gcc versions later than 7 are not supported!
```
This change fixes both issues.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jyp @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69509
base-commit: 29fe84cac7eaedecd670847d775394b061064e00
