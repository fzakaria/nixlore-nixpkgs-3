From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installer: Make nixos-rebuild test and dry-activate not create a symlink in the current directory
Date: Sat, 11 Apr 2020 13:21:16 +0000
Message-ID: <84996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84996
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Before this commit, `nixos-rebuild test` and `dry-activate` would create a `./result` symlink in the current directory. This commit makes them not do that. See #12665, specifically [this comment](https://github.com/NixOS/nixpkgs/issues/12665#issuecomment-375892587). There's some more information in the commit message.

###### Things done

Note: I have not been able to test the flake-specific code. I've also had to comment out line 256 to 262 to prevent `nixos-rebuild` from `exec`ing the "broken" version of itself.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - Up by 432 bytes
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84996
base-commit: ce419005bbc2e7e701519458916ef1cca54bc6ed
