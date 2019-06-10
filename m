From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update lilypond*
Date: Mon, 10 Jun 2019 08:26:27 +0000
Message-ID: <62937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Rework both to use `fetchgit`
- ~~Use `rsync` in `lilypond` build~~
- Add me as maintainer of `lilypond` (and by extension `lilypond-unstable`)
- Mark `lilypond` broken on darwin (segfault on my machine, been failing on hydra awhile)
- Upgrade `lilypond-stable` from `2.19.65` to `2.19.83`
- Prefer `overrideAttrs` to `overrideDerivation` in `lilypond-unstable`
- Use fonts from `ghostscript` instead of pointing to a nonexistent urw-fonts repo
- Install fonts to the `lilypond` `datadir`
- Update LilyJAZZ font

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62937
base-commit: c58b5f6f4bc5ef11b2581e851aca63773a429db6
