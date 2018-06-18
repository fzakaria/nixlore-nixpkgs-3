From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-18.03/pgbackup: Fix bug in postgresql-backup module that causes to fail
Date: Mon, 18 Jun 2018 22:12:42 +0000
Message-ID: <42182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42182
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `postgresqlBackup` module fails to backup the database.
User `root` is ignored and pg_dump does not create a backup (at least in newer postgres version?).
See https://github.com/NixOS/nixpkgs/issues/41388

This is a hotfix for 18.03. See https://github.com/NixOS/nixpkgs/pull/42133 for a more thorough
refactoring of the `postgresqlBackup` module.

###### Things done
Run pg_dump as postgres super user instead of root. Otherwise

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42182
base-commit: 4f9f2cbb40d37f975fd71693941973b36c1569ca
