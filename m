From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xmonad: Allow alternative path
Date: Tue, 08 Nov 2016 18:18:18 +0000
Message-ID: <20260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20260
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is something I had to do for #20258

Essentially, I want to be able to decoratively define my XMonad configuration and not have to move files around in my home folder.

This patch will cause XMonad to continue exhibiting its default behaviour of loading `~/.xmonad/xmonad.hs` but fall back onto `/etc/xmonad/xmonad.hs`, should the former not exist.
This change will have no impact on existing XMonad users.

**Could somebody with Haskell experience check out my patch and see how it could be refactored? I am sure it is not very elegant right now but it works :smile:**

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20260
base-commit: 229bac0d09077a0f2eb54e5257737fd237917411
