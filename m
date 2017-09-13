From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pythonPackages.textacy: init at 0.4.1
Date: Wed, 13 Sep 2017 22:44:29 +0000
Message-ID: <29334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29334
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Natural language processing with Python under Nix.

* This change adds the textacy python package and its dependencies.
* Versions have been tweaked on some dependencies where necessary.
* Finally, this change also adds python package derivations for the language model datasets required for many NLP functions.

###### Datasets

The language data models can't be downloaded in the way described by the spaCy docs because their download script is a wrapper around `pip install`. The data files total a couple GB and need enough `/tmp` space to assemble. I'm assuming that because the derivations exist under an attrset, they won't be automatically built by Hydra (good).

#### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` -- didn't use nox but have tested build of `mopidy-gmusic`, but not the "oslo" packages because they are already marked broken.
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @sdll

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29334
base-commit: 7af36040e80c500679a58ff0549a1b582cc740fa
