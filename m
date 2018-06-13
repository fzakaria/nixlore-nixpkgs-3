From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim: 0.2.2 -> 0.3.0
Date: Wed, 13 Jun 2018 13:24:46 +0000
Message-ID: <41922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41922
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog at https://github.com/neovim/neovim/commit/44c6deb91ac917703c157d564eb3accbff4d37af

Fixed missing manpage.
Remove the indirection for the python interpreters (why was it there in the first place ? I am afraid there is a good reason but I don't know it).

Sadly we still can't run the tests but if anyone is interested, this used to be possible with
https://github.com/NixOS/nixpkgs/pull/33903#pullrequestreview-97792751

###### Motivation for this change

Neovim is freaking cool

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/41922
base-commit: 9c495cffd01f8aa0a47a19dea7bb6338ae608ab1
