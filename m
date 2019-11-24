From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ubootTools: use tools-only_defconfig instead of allnoconfig
Date: Sun, 24 Nov 2019 16:47:42 +0000
Message-ID: <74054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74054
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes more features in the tools, like support for Flat Device Tree
files in mkimage.

###### Motivation for this change

My boot loader configuration for my chromebook fails with
```
/nix/store/pxar3ajcsmiv6s1rii4dy5qjwh5jbilc-uboot-allnoconfig-2019.10/bin/mkimage: unsupported type Flat Device Tree
```
This used to work, and I haven't tracked down what changed to remove FDT support from `mkimage`, but I'm assuming it's some internal change within uboot's configuration.

Surveying other implementations for guidance, [arch (community)][arch-pkgbuild] uses plain `defconfig`, while [debian][] uses `tools-only_defconfig`, without FDT signatures due to GPL concerns.

For the config changes that result from this change, see the [full diff][].

[arch-pkgbuild]: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/uboot-tools&id=7962de3d9067bd9b2eed49475ea7288b814ef325#n20

[debian]: https://salsa.debian.org/debian/u-boot/blob/20c6dea05a890e234df091fd4e17742902cd9bab/debian/rules#L113-117

[full diff]: https://gist.github.com/thefloweringash/a94b0e208b8cb6d3ab51a999474e1b35

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @samueldr @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74054
base-commit: 1ced1425aaedf03752240917c2831367969e6d67
