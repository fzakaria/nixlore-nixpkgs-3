From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mecab: init at 0.996
Date: Sun, 12 Jun 2016 15:10:48 +0000
Message-ID: <16175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16175
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Anki has a few plugins that use mecab for parsing Japanese text. Packaging mecab was easier than using the 32bit binary downloaded by Anki.

The chicken-and-egg setup of the derivation is because mecab has a tool called mecab-config for processing new dictionaries. We can't bundle a dictionary with mecab without building mecab first, then processing the dictionary in a second derivation, and finally building a third derivation of mecab that includes a dictionary.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  (Note: Anki does not depend on mecab, only anki's plugins do)
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16175
base-commit: 6008d11fbbf738c9b80b24998e7d20c2b869acf4
