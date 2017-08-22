From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpPackages.memcache: fix php startup warning
Date: Tue, 22 Aug 2017 21:29:35 +0000
Message-ID: <28482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28482
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds make flag for compiling to prevent "unable to load dynamic library"
warning.

Example output:
`PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/b32xqnj7f1y6b8x558js7bsm6i2i1cnx-php-memcache-3.0.8/lib/php/extensions/memcache.so' - /nix/store/b32xqnj7f1y6b8x558js7bsm6i2i1cnx-php-memcache-3.0.8/lib/php/extensions/memcache.so: undefined symbol: mmc_queue_remove in Unknown on line 0`

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28482
base-commit: d9b27fa623e2de5c2f8ffbba1332725e7b8374bc
