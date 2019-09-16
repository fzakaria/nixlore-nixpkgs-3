From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5ct: 0.39 -> 0.41
Date: Mon, 16 Sep 2019 12:27:52 +0000
Message-ID: <68893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68893
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://sourceforge.net/p/qt5ct/code/HEAD/tree/trunk/qt5ct/ChangeLog):

> Version 0.40
> * using separate thread for icon theme loading
> * replaced deprecated code
> * **fixed wayland application id (Chris Rendle-Short)** (https://github.com/NixOS/nixpkgs/pull/67559)
> * updated Catalan translation (Toni Estévez)
> * updated Greek translation (Dimitrios Glentadakis)
> * updated Spanish translation (Toni Estévez)
> * updated Polish translation (Evo)
> * updated Brazilian Portuguese translation (VaGNaroK Mist)
> 
> Version 0.41
> * fixed crash on icon theme search (regression since 0.40)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/ck64wcgcv8ljjij9c7v1c9zdca2sa9mv-qt5ct-0.39
/nix/store/ck64wcgcv8ljjij9c7v1c9zdca2sa9mv-qt5ct-0.39	 564.0M
$ nix path-info -Sh /nix/store/cxmqaanavipd555662f65nz4n0i5z3am-qt5ct-0.41
/nix/store/cxmqaanavipd555662f65nz4n0i5z3am-qt5ct-0.41	 521.2M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @ralith, @lightbulbjim

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68893
base-commit: e795af387c68d957a21d2d6185439f5a1ef29b5c
