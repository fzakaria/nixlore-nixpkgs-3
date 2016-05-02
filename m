From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.neovim: 0.0.38 -> 0.1.7
Date: Mon, 02 May 2016 13:25:02 +0000
Message-ID: <15163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15163
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #15161 .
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
- [x] Tested execution of all binary files (usually in `./result/bin/`) (see below)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
### Test

I tested this by building my system on https://github.com/matthiasbeyer/nixpkgs/commit/4aa25e8ac403cf8618a426ec770e5fa96f4463a2 which is essentially the same as the commit from this PR and then I started neovim, which didn't yield the issue described in #15161 .

I wonder why this package was outdated so much. There were almost 10 versions between the last version in nixpkgs and this version. Anyways, ... I managed to solve this, I guess.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15163
base-commit: 7fec04cd7f840cb324c45c12fbbea18fb796c0be
