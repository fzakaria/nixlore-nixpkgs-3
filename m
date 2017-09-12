From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix build of python3Packages.spacy
Date: Tue, 12 Sep 2017 22:28:36 +0000
Message-ID: <29291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29291
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ftfy package was added for spaCy and is only used by spaCy.

This change downgrades its version to meet the bounds specified by spaCy (>=4.4.2,<5.0.0).

Relevant to #28643.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change -- built `python3Packages.spacy`
- [X] Tested execution of all binary files -- `./result/bin/ftfy`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @sdll @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29291
base-commit: 5488e4264115cfc27028ac70adcbff423d0974be
