From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nox: fix darwin build
Date: Mon, 01 May 2017 22:15:03 +0000
Message-ID: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nox disappeared on hydra because `dogpile.cache` was marked as linux only. http://hydra.nixos.org/eval/1355152#tabs-removed

/cc @FRidh I noticed that setuptools tried to download dependencies at build time. The [`distutils.cfg`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/distutils-cfg/default.nix#L12) is supposed to prevent that but, I don't see it referenced anywhere.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25414
base-commit: a5f436814a2f6197172abced752df7cb26c63b1d
