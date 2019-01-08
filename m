From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus-engines.mozc: 2.20.2673.102 -> 2.23.2815.102
Date: Tue, 08 Jan 2019 18:05:04 +0000
Message-ID: <53663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53663
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version bump. Includes some dictionary updates.

https://github.com/google/mozc/compare/280e38fe3d9db4df52f0713acf2ca65898cd697a...afb03ddfe72dde4cf2409863a3bfea160f7a66d8

cc maintainers @gebner @ericsagnes

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tested that Hiragana input works.  Mozc Settings also seem to work as before.

Note that I had to kill the lingering previous-version `mozc_server` because it stayed around after `nixos-rebuild switch`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53663
base-commit: e6133502a281e7a0be4981aa2997ad6dabf2dd0a
