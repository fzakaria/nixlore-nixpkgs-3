From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] boehm-gc: remove libatomic_ops, guile: 2.2.3 -> 2.2.4
Date: Sat, 08 Jun 2019 02:29:39 +0000
Message-ID: <62850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62850
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Follow up of #54402 for staging. This completely removes the `libatomic_ops` dependency of `boehm-gc` and removes the no longer needed `dontStrip` attribute.

`libatomic_ops` is not known to be needed on any platform supported by Nix, and if any platform did need it, it would still not work correctly because boehm-gc requires that all dependents link to `libatomic_ops` as well, if `boehm-gc` is linked with `libatomic_ops`. This is not currently done, so any package that uses `boehm-gc` would currently fail to compile on such a hypothetical platform. See #54402 for more details.

I also updated guile to 2.2.4.

cc @dtzWill because you reviewed #54402

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62850
base-commit: 682bc7ce1c66bdb461d73f0bdba636b44f11dff5
