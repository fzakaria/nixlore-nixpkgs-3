From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildbot: 1.1.0 -> 1.1.1, fix build
Date: Sun, 29 Apr 2018 16:09:28 +0000
Message-ID: <39679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39679
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildbot is currently broken as the result of two incomplete semi-automated/bulk updates. #36964 updated buildbot without updating its plugins (or buildbot-worker, but it was updated later in #37168), I don't think this caused any problems, but we should try to avoid this in the future. More importantly, #38483 updated buildbot-pkg, which implicitly updates the plugins, so they now fail to build due to hash mismatches.

###### Things done

This PR updates all of buildbot to 1.1.1, and fixes the hashes of the plugins.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39679
base-commit: 905b03bce29601c23848ea6bdb4d7b879750041f
