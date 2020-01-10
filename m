From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tdesktop: 1.8.15 -> 1.9.3
Date: Fri, 10 Jan 2020 17:38:17 +0000
Message-ID: <77453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77453
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~**Update:** I've opened an upstream issue regarding the build problems with the previous GYP approach: https://github.com/telegramdesktop/tdesktop/issues/7001.~~ -> The GYP approach is now deprecated.

~~Unfortunately quite a few things changed and the build still fails :o
I cannot finish this ATM, help is very welcome if someone has time for it :)
Feel free to modify/reuse my commit, open a new PR, etc.~~
The build should work now.

Current PKGBUILD file from Arch (reference): https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop

Upstream build instructions (unfortunately a complete mess :o):
https://github.com/telegramdesktop/tdesktop/blob/dev/docs/building-cmake.md

~~Rejected PR for the build errors with the GYP approach:
https://github.com/telegramdesktop/tdesktop/pull/6920 (mentioned build instruction updates: https://github.com/telegramdesktop/tdesktop/commit/3b562bfa3a087fdcb2ac423953e28792e177eac1).~~

Relevant Arch package changes (our version is based on the Arch package, mainly for the patches, but we also require some additional changes):
- https://git.archlinux.org/svntogit/community.git/commit/?id=23eff2b1ef7435441e93120618ca899f0b0e7e61
- https://git.archlinux.org/svntogit/community.git/commit/?id=6a19e949724b2e2bfcdcf2081111ecd46108e449

~~(Edit: Seems like I missed the opportunity to open this as a draft PR... :o)~~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77453
base-commit: d5f9a98e0610f54dec5c3d2f6114b4ae3b4139dc
