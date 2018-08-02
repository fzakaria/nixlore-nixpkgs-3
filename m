From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pg_journal: init at 0.2.0 & fixed some PostgreSQL plugins related issues
Date: Thu, 02 Aug 2018 19:34:41 +0000
Message-ID: <44379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44379
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Triggered by [Discourse: Q: Services logging to stderr preferred over logging to syslog?](https://discourse.nixos.org/t/q-services-logging-to-stderr-preferred-over-logging-to-syslog/588) I packaged the [`pg_journal`](https://github.com/intgr/pg_journal) plugin that logs PostgreSQL messages to the systemd journal.

###### Things done

* packaged `pg_journal` at version 0.2.0 (including some patches)

* fixed some PostgreSQL plugins related issues.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @ocharles as maintainer of the `postgresql` package. Ollie, what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44379
base-commit: 81e65071bbc586a0c6622beecd482b69f5a02172
