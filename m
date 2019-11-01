From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rubyPackages: remove global v8 pinning
Date: Fri, 01 Nov 2019 13:06:14 +0000
Message-ID: <72419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72419
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The motivation behind this is the failing build of `v8_3_16_14` on aarch64-linux, which causes gitlab to fail (https://github.com/NixOS/nixpkgs/pull/68550#issuecomment-548604681) because it depends on ruby packages that depend on the broken v8 version because of an old version pinning.
The only ruby package that does not build with the latest v8 is `therubyracer` and it is not referenced by any other expression.

This removes the global pinning of v8 to 3.16.14 and also removes the
unreferenced package 'therubyracer'.
**edit**: This now also removes the no longer referenced v8 version 3.16.14 and limits the supported platforms of v8 version 3.14 to x86_*-linux

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

- [x] Successfully ran nix-review:

Result of `nix-review` [1](https://github.com/Mic92/nix-review)

  5 package were build:
- gitlab
  - gitlab-ee
  - rubyPackages_2_4.libv8
  - rubyPackages_2_5.libv8
  - rubyPackages_2_6.libv8

ping @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72419
base-commit: 021a5cc6ab13fc87dff57b46b90beee400cc6e34
