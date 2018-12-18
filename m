From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Pdfmod module
Date: Tue, 18 Dec 2018 13:48:27 +0000
Message-ID: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Change to new mono version due to mono/mono#6752 (mono 5.8 is the default, and it still fails with that, mono 5.10 should work, but as long as it builds with 5.14, I though why not go with that). Also pdfmod has always needed gconf to be installed as well, so I've included a stupid little module which just installs both packages together -- unsure how else to solve this otherwise.

/cc @obadz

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
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52484
base-commit: ca0c253a8066d32518e015e1befa27879fffcde0
