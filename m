From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cppcheck: enable z3 support
Date: Tue, 26 May 2020 11:02:44 +0000
Message-ID: <88934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88934
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
cppcheck gained support to use Z3 in version 2.0: https://sourceforge.net/p/cppcheck/news/2020/05/cppcheck-20/
```php
$ nix path-info -hS /nix/store/x7qm2iic30smcdfccdh8klyf9y0rl5ia-cppcheck-2.0
/nix/store/x7qm2iic30smcdfccdh8klyf9y0rl5ia-cppcheck-2.0          45.0M
$ nix path-info -hS /nix/store/yfpb8vq19gkmr0wvlsqyhkjvlah6yclb-cppcheck-2.0
/nix/store/yfpb8vq19gkmr0wvlsqyhkjvlah6yclb-cppcheck-2.0         131.3M
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88934
base-commit: fdecd9eedab4dca3e526005b666a3bb5a14d16d6
