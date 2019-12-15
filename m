From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql-backup: Use saner defaults for pg_dump
Date: Sun, 15 Dec 2019 12:51:33 +0000
Message-ID: <75692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75692
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change removes defaults from the pg_dump options.
Rational:

- -b : Include large objects in the dump. This is the default behavior except when --schema, --table, or --schema-only is specified. Since this is the case here, the option is simply redundant.
- -o : This option has two issues
  - It is documented as
    > Dump object identifiers (OIDs) as part of the data for every table. Use this option if your application references the OID columns in some way (e.g., in a foreign key constraint). Otherwise, this option should not be used.
    This option is highly specific to application behavior that requires it and *should not be used otherwise*, making it a poor choice for a default value.
   - It is no longer supported in [recent versions](https://github.com/postgres/postgres/commit/578b229718e8f15fa779e20f086c4b6bb3776106)

Removing these settings seems a saner default.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @markuskowa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75692
base-commit: 86ed15dcce7de9c9cac5755663b622142a89d76d
