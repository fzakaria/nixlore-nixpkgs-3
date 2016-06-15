From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shiboken: add support for Python 3.5
Date: Wed, 15 Jun 2016 17:38:38 +0000
Message-ID: <16252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16252
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Shiboken (and thus pyside) do not support Python 3.5 for a trivial reason (3.5 is not listed in the list of supported versions).

Upstream development is stalled as these trivial patches are not being merged:

https://github.com/PySide/Shiboken/pull/78
https://github.com/PySide/Shiboken/pull/79
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- 
  [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Development upstream is stalled, but this is a trivial patch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16252
base-commit: 9ff91371d040941c347b95dc7ea081a9c6aa4d0e
