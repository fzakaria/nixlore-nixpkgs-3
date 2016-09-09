From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: bash with special readline, so we can have custom mode in the prompt
Date: Fri, 09 Sep 2016 12:57:39 +0000
Message-ID: <18464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18464
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The motivation for this is basically this: https://github.com/calid/bash#bash-with-configurable-mode-strings

First, I try to patch readline with the patches from https://github.com/calid/readline so I can then build bash with this custom readline.

Although I fail to patch readline properly (it always reports another hash for one of the patches).
Can someone please help me?

([relevant mailinglist thread](http://lists.science.uu.nl/pipermail/nix-dev/2016-September/021687.html))
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18464
base-commit: d1b34967fea22f535c1a009f3af290c347455e8a
