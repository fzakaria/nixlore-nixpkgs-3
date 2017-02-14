From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vim_configurable: support managing plugins in "vim packages"
Date: Tue, 14 Feb 2017 07:31:54 +0000
Message-ID: <22776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22776
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message:
> Version 8 of vim adds the concept of "vim packages": subdirectories of
any directory listed in vim's "packpath" option, containing one or more
vim plugins. Vim will automatically load plugins placed in a package's
"start" subdirectory, while those placed in an "opt" subdirectory can be
loaded manually.
>
> Correspondingly, vimrcConfig's packPath option accepts a set with
"start" and/or "opt" attributes containing lists of nix packages, which
are then combined into a vim package, which is then added to vim's
packpath.

I just tried to find the simplest thing that would work.  Feedback welcome.
  
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22776
base-commit: 40da17902be4706a91dd6482585de524c9c756d7
