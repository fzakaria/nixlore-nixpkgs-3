From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdbm: enable compatibility layer for dbm
Date: Mon, 18 Jul 2016 11:39:31 +0000
Message-ID: <17063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17063
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some tools (e.g. ocaml `dbm` package) compile against the old `dbm` API. `gdbm` is perfectly suitable for this, but you need to enable its compatibility layer:

http://www.gnu.org.ua/software/gdbm/manual/html_section/gdbm_19.html

Since it's a pretty small shim (a couple headers and a small library), I hope this can be enabled by default. The output size change is small (616kb -> 644kb on my linux machine).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17063
base-commit: ddfc4ba977f9a3a706e9bdcd573a10f6091220e4
