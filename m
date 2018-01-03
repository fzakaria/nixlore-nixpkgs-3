From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ncurses: fix ncurses6 build w/clang
Date: Wed, 03 Jan 2018 14:55:24 +0000
Message-ID: <33376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33376
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Un-break ncurses6 on clang (it's been broken a long time).

Recent hydra log demonstrating this on Darwin: https://hydra.nixos.org/build/66447097/nixlog/3

Follow-up might want to enable ncurses6 on Darwin instead of using 5, not sure if there are other reasons for using 5 on Darwin but 6 on Linux. (cc @LnL7 @copumpkin).

--------

First commit simplifies and is what I think is "best"; second shows what it would look like to un-break ncurses6 on clang but avoids triggering mass-rebuild... at the cost of being significantly uglier :).

I'm good with either being merged, wasn't sure how folks would feel.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33376
base-commit: ab1fdc784d41252db40484cb51d26a8b5894f424
