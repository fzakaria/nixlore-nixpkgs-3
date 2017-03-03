From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Qt 5.8 and Plasma 5.9
Date: Fri, 03 Mar 2017 14:38:52 +0000
Message-ID: <23446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23446
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

Package updates:
- Qt 5 has been updated to 5.8.0 (new default).
- Plasma 5 has been updated from 5.8.6 to 5.9.3.
- libxkbcommon has been updated from 0.6.1 to 0.7.1 (needed by Plasma 5.9) (mass-rebuild).

### Testing

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Travis will not be able to rebuild all the dependent packages, but I am rebuilding locally and I will push additional package fixes as necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23446
base-commit: 9ed232b73041ebf7d82ba5b1a79ea4bba6aad857
