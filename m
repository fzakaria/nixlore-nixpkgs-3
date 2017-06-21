From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-dogpile-cache: do not depend on dogpile_core
Date: Wed, 21 Jun 2017 18:51:22 +0000
Message-ID: <26751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26751
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> As of dogpile.cache 0.6.0, dogpile.core as a separate package is no longer used by dogpile.cache.

— https://bitbucket.org/zzzeek/dogpile.cache/src/22574be17ad336ce5900f543c22ec5cd044d90ee/dogpile/core.py?at=master&fileviewer=file-view-default#core.py-3:4

Otherwise `nox` somehow fails to import `dogpile.cache`: after `import dogpile`, `dogpile.__path__` contains only `dogpile.core` directory, even though it has no `__init__.py` and `dogpile.cache` has one.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26751
base-commit: e89e96a7551e4213f50e0f44467546a26d42ea5f
