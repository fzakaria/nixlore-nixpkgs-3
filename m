From: "szszszsz" <szszszsz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.5
Date: Sat, 10 Aug 2019 10:40:34 +0000
Message-ID: <66430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66430
X-GitHub-Login: szszszsz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update glm package to latest version

Builds; not tested in action

###### Motivation for this change
Package version update to the latest. API has changed lately, and 0.9.8 does not work with new applications.
Removed GCC7 platform patch, ported from newer glm - commit `384dab02e45a8` (from which the patch is ported) is already a part of 0.9.9.5 release, and available from 0.9.9.0.
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (Fedora 29)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
Calling last file updater - cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66430
base-commit: 8ade595b945d6a54d6f667634daaef2ae6205bfd
