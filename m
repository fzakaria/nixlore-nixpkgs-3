From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-configurable: fix python support
Date: Fri, 27 Jul 2018 22:20:02 +0000
Message-ID: <44167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44167
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This seems to be a regression since https://github.com/NixOS/nixpkgs/pull/43886, python support currently only works on darwin.

/cc @FRidh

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```diff
 VIM - Vi IMproved 8.1 (2018 May 18, compiled Jan  1 1970 00:00:01)
 Included patches: 1-146
 Compiled by nixbld
 Huge version without GUI.  Features included (+) or not (-):
-+comments          +libcall           -python            +viminfo
++comments          +libcall           +python            +viminfo
 +conceal           +linebreak         -python3           +vreplace
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44167
base-commit: 782342cf301a4e4fd6a840c37a8826af9344f818
