From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mysql80: init at 8.0.17
Date: Sun, 21 Jul 2019 12:32:09 +0000
Message-ID: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

MySQL 8.0 is a new shiny. Need mysql80 binaries so that we can start testing our app with it.

Related links:

* [MySQL 8.0 Release Notes](https://dev.mysql.com/doc/relnotes/mysql/8.0/en/)
* [What's New in MySQL 8.0](https://www.mysql.com/why-mysql/white-papers/whats-new-mysql-8-0/)

The PR introduces version ~~8.0.16~~ 8.0.17.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

###### Other comments

This is my first submission to nixpkgs. It's just an adaptation of the `mysql57` scripts, with updates for compiler compatibility.

I've done *very light* testing (manually launching `mysqld`; using `mysql` to create a small database+table).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65221
base-commit: 31a6c5a7b507847221598b0d14dd41e935afea4e
