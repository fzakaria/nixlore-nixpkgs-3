From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pstoedit: patch to ensure gs-9.22 compatibilty
Date: Tue, 10 Jul 2018 11:39:23 +0000
Message-ID: <43280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43280
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`pstoedit` calls ghostscript with the `DELAYBIND` option. This option is not support anymore
in gs-9.22. It is now called `REALLYDELAYBIND`. Newer versions of `pstoedit` add a compatibility switch
(`-rdb`) to activate the new option. However, programs like inkscape, which call `pstoedit` in the background do not know about this requirement and will fail eventually (i.e. `gs` refuses to the take old  `DELAYBIND` option).

With this patch typesetting LaTex formulas in `inkscape` works again.

###### Things done
Introduce patch to turn on `-rdb` command line option by default.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @MarcWeber

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43280
base-commit: 7b6510e455ee83f22aef8deb9ff493e944ffc901
