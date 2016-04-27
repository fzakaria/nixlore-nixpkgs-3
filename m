From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php: add default php.ini
Date: Wed, 27 Apr 2016 06:22:12 +0000
Message-ID: <15018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15018
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

PHP had no `php.ini` file set by default.
It is useful to have one so cli mode php can run with sane settings. (see #9625)

The following PR does:
- set the `php.ini` in the php package to the provided `php.ini-production` (for reference Archlinux does the [same](https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/php#n183))
- remove the `php-recommended.ini` as it become meaningless
- update the services that were using `php-recommended.ini` (namely httpd and phpfpm)
- remove the `services.phpfpm.phpIni` option as it redundant and there is no need for another way to override `php.ini`

~~One could consider to have the default `php.ini` immutable in the store could be an issue, but php provides many (too much?) ways to change this functionality so this shouldn't be a problem.
The normal way would be to use `/etc/php.ini` to add or change settings, else it is possible to use no setting file with the `-n` flag, use a different file with the `-c` flag or override it with the `PHPRC` environment variable.~~

**update**
- added a `phpOptions` to the fpm service

cc 
- php maintainer @globin 
- phpfpm module creator @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15018
base-commit: b539f8e4680e3a0ab72fe48e1105c22a939ff4cd
