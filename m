From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bat-extras: init at 20200408
Date: Thu, 23 Apr 2020 01:49:51 +0000
Message-ID: <85836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85836
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some wrappers tools for `bat`. Not by the same dev but they are linked on https://github.com/sharkdp/bat.

I don't know if I do `chmod u+x` for nothing or if there's a way to force `wrapProgram` even if the sh is not executable.

The `--replace '$PAGER' '${less}/bin/less'` parts are weird. I tried to replace `less` with `wrapProgram` at first but failed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/zyb128zq9jydyv1l53yjx6bwgw09hwq8-bat-extras-20200408	  36.4M

with all optional enabled
/nix/store/a4jav90xic79vn8kgxm3zi51a9zc9dy5-bat-extras-20200408	   1.1G

maybe cc the bat maintainers @dywedir @lilyball

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85836
base-commit: 9409f5ba2d4d5350de161aedebd5ba0c6d3bf9f7
