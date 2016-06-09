From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Qt: 5.6.0 -> 5.6.1
Date: Thu, 09 Jun 2016 15:45:35 +0000
Message-ID: <16092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16092
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested Krita (#15891) with this, works fine. Notice changes in the build process for `qtbase` -- `qt-everywhere-*` archive is no longer required (nor available). Patches was modified with regular expressions to accommodate for changes. cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16092
base-commit: 09d63127de6ed74be5947322f8af3b0c8b393374
