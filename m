From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix ddclient extraConfig
Date: Thu, 13 Jun 2019 15:30:53 +0000
Message-ID: <63087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63087
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This superceeds https://github.com/NixOS/nixpkgs/pull/39092

According to commit ba0ba6dc7934a6b4cc5d4090739a3a1c839afe67 (which is cherry-picked here, but completely rewritten), the domains should be last.

This commit fixes this.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Not tested at all.

Unfortunately, ddclient has no maintainer but @dezgeg was the person who edited the file recently (as in "was the last one touching the ddlcient package defintion), so they get pinged here (sorry).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63087
base-commit: b6e10d79e96487b412ae8a8db5d1bff1b2b58646
