From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wallabag: init at 2.1.1
Date: Thu, 13 Oct 2016 20:20:10 +0000
Message-ID: <19528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19528
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Added the [wallabag](https://wallabag.org) read it later PHP web app.

---

To use, set `$WALLABAG_DATA` to for example to `/var/lib/wallabag/app`. Inside that directory, put the [configuration files](https://github.com/wallabag/wallabag/tree/master/app/config) in `config/`. Data will be written to `$WALLABAG_DATA/../var/` (`/var/lib/wallabag/var/`).

So the directory structure is
```
/var/lib/wallabag
 - /app (<- $WALLABAG_DATA)
 - - /config
 - - - *.yml
 - /var
 - - /cache/*
 - - /logs/*
 - - /sessions/*
```
Due to hard-coded relative paths in the Symfony framework there is no simpler solution.

Tested:
- [x] existing installation with MySQL database
- [ ] fresh install
- [ ] file import
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19528
base-commit: 8c465c5201e819486b3072be563738cc1801e8d7
