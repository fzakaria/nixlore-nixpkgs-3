From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: Create libtinfo symlink
Date: Thu, 22 Dec 2016 03:16:26 +0000
Message-ID: <21350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21350
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some applications expect libtinfo to be a separate library to libncurses; this fixes that.

Fedora's workaround which does the same thing: https://github.com/commercialhaskell/stack/issues/1012#issuecomment-259675831

Arch's: https://aur.archlinux.org/packages/ncurses5-compat-libs/

Gentoo example: https://forums.gentoo.org/viewtopic-t-996220-start-0.html

###### Motivation for this change


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21350
base-commit: 3e1ad389092ac25069cb72efeb59aa40cd1ccca0
