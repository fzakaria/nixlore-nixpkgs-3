From: "zgrannan" <zgrannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skypeforlinux: 8.18.06 -> 8.20.0.9
Date: Sun, 22 Jul 2018 05:46:12 +0000
Message-ID: <43956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43956
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`skypeforlinux` currently does not build (for me) on 18.03. It appears that the root cause is that Skype version `8.18.06` is no longer available in the Skype repo here: https://repo.skype.com/deb/pool/main/s/skypeforlinux/. Therefore, I've changed the version to the next version available in that repository.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43956
base-commit: c7ac94bd0c959d90bba4ec40333166d0d3b44795
