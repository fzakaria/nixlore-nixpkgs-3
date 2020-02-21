From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb-connector-c: add mysqlclient.pc pkgconfig symlink
Date: Fri, 21 Feb 2020 23:22:04 +0000
Message-ID: <80756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80756
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some projects, like the [mysqlclient-sys](https://crates.io/crates/mysqlclient-sys) rust crate, use `pkg-config` to locate the `mysqlclient` library.

The `mariadb-connector-c` package only provides compatibility links for the mysql libs and includes. Adding the `mysqlclient.pc` link increases the compatibility with the build expecting the alternative name.

This fixes the currently failing build of `bitwarden_rs-mysql` in `master` and `release-20.03`.

ZHF: #80379

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80756
base-commit: f43ec582d4fd7fe192fa008134481f4ffa2eaf11
