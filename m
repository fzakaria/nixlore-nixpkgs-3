From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tempita: 0.5.2 -> 0.5.3-2016-09-28, Python 3 support
Date: Sun, 29 Apr 2018 23:56:15 +0000
Message-ID: <39692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39692
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tempita is abandoned upstream (no release since 2013, website redirects to archive.org), but sqlalchemy-migrate depends on it. There is a [fork available](https://github.com/gjhiggins/tempita) that fixes Python 3 compatibility. This fork is used by the official [Arch Linux tempita package](https://www.archlinux.org/packages/community/any/python-tempita/).

###### Things done

This PR updates tempita to use this fork, so that it works with Python 3.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39692
base-commit: 30c3487e0451defff5b438b425b16e33d46d98e3
