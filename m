From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups service: Automatically detect Gutenprint in drivers
Date: Sun, 20 Aug 2017 12:24:42 +0000
Message-ID: <28423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28423
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #28273 or the commit message.

TODO:
- [x] Should we remove the old option or leave it there?
- [x] Mention this in the changelog?
  - Probably unnecessary since this change is backwards compatible and prints a warning

Advantages:
- Using a customized `gutenprint` derivation in `drivers` should be possible.
- Consistency (Gutenprint isn't an exception anymore).

Disadvantages:
- Adding a `gutenprint` derivation to `drivers` will cause automatic PPD updates (which isn't obvious from the description - This shouldn't be a problem though)
- Some people will have to change their config or they will get an annoying warning.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28423
base-commit: 2639bcee5d63a0c81dc1e66fd3fc463344dd9d7b
