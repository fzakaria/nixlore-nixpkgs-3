From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbass: 2.4.14 -> 2.4.15
Date: Mon, 30 Dec 2019 12:57:13 +0000
Message-ID: <76692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76692
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`libbass` was updated to 2.4.15 on December 17, 2019. As documented in [the source comment](https://github.com/NixOS/nixpkgs/blob/2d0a2044b3cc2e3ca93588aa49a0d7229dbe3ab6/pkgs/development/libraries/audio/libbass/default.nix#L3-L6) this breaks the package as the download file is replaced in-place and the hash sum changes (of course). It also breaks the packages `ultrastar-manager` and `ultrastar-creator` that depend on `libbass`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76692
base-commit: 646c641358de1c0856bfe46e369c45fd5a8fd617
