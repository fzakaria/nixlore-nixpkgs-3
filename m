From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk: add missing libXdamage dependency
Date: Wed, 09 May 2018 01:47:33 +0000
Message-ID: <40195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40195
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

webkitgtk-2.4.11 fails to build due to a missing dependency on libXdamage. This change is needed so that gnucash-2.6 builds, which in turn is needed to provide an upgrade path from gnucash-2.4 (previous default) to gnucash-3.1 (new default). See #39616 

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ~[ ] Tested execution of all binary files (usually in `./result/bin/`)~
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note: I successfully ran gnucash-2.6 with this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40195
base-commit: 2be9f022012a499c941e3a044a70f90388cd946d
