From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idris: Fix build-idris-packages
Date: Tue, 22 Aug 2017 20:15:47 +0000
Message-ID: <28479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28479
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
idrisPackages.with-packages [] was broken. No output was ever produced for any package, and even Prelude failed to import.

This minor change makes it possible to at least run a basic "Hello, World!" in the interpreter again, and module imports *seem* to work, eg:

    nix-shell -p 'idrisPackages.with-packages [ idrisPackages.lightyear ]'
    idris -p lightyear
    :module Lightyear

... does not simply error out. All in all I think it's strictly an improvement, though there may still be pitfalls that I havent't immediately identified.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28479
base-commit: 4565378641e668a15ba0d03a6ecec297551c74f9
