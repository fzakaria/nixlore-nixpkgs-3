From: "guserav" <guserav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python37Packages.py3status: Fix prefetch replacements
Date: Tue, 04 Jun 2019 03:42:05 +0000
Message-ID: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645
X-GitHub-Login: guserav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I found my py3status crashing with ```py3status: setup error (FileNotFoundError) parse_config.py line 722``` after doing an update. It seems like this error comes from the fact that the replaces of in this case file to the path in /nix/store are failing because the py3status repo changed from '' to ""

###### Things done
Adjusted the sed commands and checked with the code base if they would apply.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62645
base-commit: 19b9dd603a2e4988f9ac19af868b952cdec85717
