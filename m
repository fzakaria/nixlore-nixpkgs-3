From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] screenkey: 0.2 -> 0.9
Date: Mon, 12 Feb 2018 15:09:23 +0000
Message-ID: <34898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34898
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The former build was sourced from scs3jb/screenkey which has been stale since 2010, meanwhile wavexx's fork has been under development until 2016 so it made sense to update the package which has come a long way since 0.2.

The freedesktop icon-theme-spec indicates that the `XDG_DATA_DIRS` variable is second in line for dictating the user's icon theme (after `HOME/.icons`). Therefore the iconPkg is stored as **hicolor**
(the fallback theme) inside a path that is prefixed to `XDG_DATA_DIRS`.

 - updated the source from the scs3jb repository to the wavexx repository
 - including an icon-theme in the packages output
 - wrapping screenkey to point it towards the bundled icon theme

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Passes the linter: `nixpkgs-lint -f /my/nixpkgs -p 'python2.7-screenkey*'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34898
base-commit: 038b893338f78bbb879eb6a7c28d8dcd9f9064d2
