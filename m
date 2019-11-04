From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] org-packages: 9.2.3 -> 9.2.6
Date: Mon, 04 Nov 2019 01:36:42 +0000
Message-ID: <72755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72755
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the update-org script couldn't be used, as it is currently
broken. The upgrade was thus done by hand.

I also intend to backport this, as org-mode appears to be conservative with patch-level upgrades, and the git log between the two versions is basically only backports. Please confirm that's ok with you.

I have checked that the `emacs` of `nix-build -E 'with import [...]/nixpkgs {}; pkgs.emacsWithPackages (epkgs: [ epkgs.orgPackages.org-plus-contrib epkgs.orgPackages.org ])'` appears to be parsing correctly and to be parsing a file OK and to be using my org config.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rasendubi @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72755
base-commit: f3977504165d24f946ed1ad8fdc6b2bf8229e5c0
