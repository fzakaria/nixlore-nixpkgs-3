From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodePackages.'@captainsafia/legit': init at 2.0.1
Date: Sun, 05 Mar 2017 07:48:19 +0000
Message-ID: <23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23509
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`legit` is a simple Node.js package which generates `LICENSE` files which makes bootstrapping new projects locally much easier.

__Short note before merging it:__ this package is a scoped package, I built it locally using `nix-build -A "nodePackages.@captainsafia/legit"`. The executable in `./result/bin` is named `legit`.

Since this seems to be the first NPM package in the `nixpkgs` repo which is scoped, I'm unsure whether I'm missing something.

###### Things done

- [ ] Tested using sandboxing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23509
base-commit: 6c9bfa3bd78c357f9dc4c29a2c4d54ce5a7d4b7e
