From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Fri, 28 Dec 2018 07:23:23 +0000
Message-ID: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows building Vala without support for Graphviz; useful for more minimal installs where we don't want to pull it (and transitively, pango, gd, etc.) in as a dependency.

As an example with vala 0.38:
```
# with Graphviz
$ nix path-info -S /nix/store/wy3ajrqhplx7lnh4gnqv2pwd6w7insml-vala-0.38.9
/nix/store/wy3ajrqhplx7lnh4gnqv2pwd6w7insml-vala-0.38.9	  195998064

# without
$ nix path-info -S /nix/store/1nalx8vpq6hzsp40x83wwqqaw8aa3di7-vala-0.38.9   
/nix/store/1nalx8vpq6hzsp40x83wwqqaw8aa3di7-vala-0.38.9	   55116152
```
Or, from ~187MiB to ~53MiB! TBD on whether we want to enable this by default; I've left it as-is for now, and will defer on whether to enable this in more places, or create `valaMinimal`, etc. to any reviewers.  At the very least, we probably want to use this for `libsecret`, which is how I originally noticed this; building libsecret from scratch required building all of X11, since there was the following chain of dependencies:

`vala` :arrow_right: `graphviz` :arrow_right: `libXpm` :arrow_right: `xproto` :arrow_right: `libX11`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

r? @antono @jtojnar @lethalman @peterhoeg (maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53000
base-commit: f094f1d07a2199ab90fd44d468fdfe846d2d5c6d
