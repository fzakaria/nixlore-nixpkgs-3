From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Tue, 03 Sep 2019 23:23:02 +0000
Message-ID: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using sed to replace a path in a desktop file with an absolute one is a common idiom in nixpkgs: https://search.nix.gsc.io/?q=(sed%7Csubstitute).*desktop&i=nope&files=&repos= has about 150 matches.

This setup hook automates this in a similar fashion as patchShebangs. A selection of derivations are converted to using this setup hook both to test and illustrate its usage.

(the deepin changes were tested the last revision of nixpkgs where it builds)

The setup hook is designed to be able to handle several Exec= lines in a single desktop file, and handle both existing and inexsting (think `/usr/bin`), absolute and relative paths. It will bail out if the Exec= line is quoted because I am unable to implement this in bash, and I found no perl or python library which can both read and write properly quoted argv arrays in desktop files.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Ensured that relevant documentation is up to date

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68035
base-commit: b0bbacb52134a7e731e549f4c0a7a2a39ca6b481
