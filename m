From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Wed, 02 May 2018 15:30:46 +0000
Message-ID: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This reverts the bump of `qscintilla` performed in #37330 as it actively breaks the qt5-darwin support added in 734323872a7271625e4948d9732f8ad0d59e9332.

Furthermore #37330 (namely 8ee6a03a3e75c6aaf4d7cf53bd6ffc6892d89950) **never** worked when building the `qt4` variant `nix-build -A qscintilla`.

The original bump broke the following packages transitively:

* *pkgs.tora*
* *pkgs.sqlitebrowser*
* *pkgs.sonic-pi*
* and many more...

As I don't have the required resources to actively test/maintain the darwin compatibility of `qscintilla` and the `qt4` variant **never** worked since the bump, I'd vote to revert the change for now and perform a bump with tested `qt4` and `darwin` derivations.

/cc @ryantm @mpickering @peterhoeg

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39860
base-commit: 42d3b536c65176ad97d0c3047f563823b2235201
