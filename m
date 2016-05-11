From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Wed, 11 May 2016 12:30:10 +0000
Message-ID: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) (wasn't sure if there was a more specific service name appropriate here)

---

The specific motivation for implementing this: I'm currently using `rxvt_unicode-with-plugins` as my terminal, and `fish` as my shell. This works fine when starting a local `urxvt` instance, but only because `urxvt` explicitly sets `$TERMINFO` to the copy it compiled. 

However, if you attempt to `ssh` to a server, `fish` will fail to find the `rxvt-unicode-256color` terminfo file, because it uses `ncurses`, which defaults `$TERMINFO`  to `${pkgs.ncurses}/share/terminfo`, essentially. You can't solve this by setting `$TERMINFO` inside the shell, obviously, because it initializes `ncurses` long before it processes profile scripts.

Modifying the PAM environment appears to be the only sane way of affecting the pre-shell environment, which is what is required to solve this problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15384
base-commit: f9b4dc6194e077a7c03cffc0bd52b2727d88a521
