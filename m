From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Mon, 17 Jun 2019 17:32:10 +0000
Message-ID: <63355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update MariaDB to 10.3.16
Changelog - https://mariadb.com/kb/en/library/mariadb-10316-changelog/

Move mariadb_config and mysql_config to $dev output.
Move mysql binary to mysql.client

Fixed mysql_config output
before PR
```
Usage: ./result/bin/mysql_config [OPTIONS]
Options:
        --cflags         [-I/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/include/mysql -I/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/include/mysql/mysql]
        --include        [-I/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/include/mysql -I/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/include/mysql/mysql]
        --libs           [-L/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/lib/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --libs_r         [-L/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/lib/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --plugindir      [/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/lib/mysql/plugin]
        --socket         [/run/mysqld/mysqld.sock]
        --port           [3306]
        --version        [10.3.15]
        --libmysqld-libs [-L/home/home/works/src-nix/nixpkgs/result/lib/mysql  -lmysqld]
        --variable=VAR   VAR is one of:
                pkgincludedir [/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/include/mysql]
                pkglibdir     [/home/home/works/src-nix/nixpkgs/result/lib/mysql]
                plugindir     [/nix/store/63l1lwz19lj4mw03m2ra7m1vnylp8xxl-mariadb-10.3.15/lib/mysql/plugin]
```
After:
```
Usage: ./result-dev/bin/mysql_config [OPTIONS]
Options:
        --cflags         [-I/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/include/mysql -I/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/include/mysql/mysql]
        --include        [-I/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/include/mysql -I/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/include/mysql/mysql]
        --libs           [-L/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/lib/mysql/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --libs_r         [-L/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/lib/mysql/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --plugindir      [/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/lib/mysql/plugin]
        --socket         [/run/mysqld/mysqld.sock]
        --port           [3306]
        --version        [10.3.16]
        --libmysqld-libs [-L/home/home/works/src-nix/nixpkgs/result-dev/lib/mysql  -lmysqld]
        --variable=VAR   VAR is one of:
                pkgincludedir [/home/home/works/src-nix/nixpkgs/result-dev/include/mysql]
                pkglibdir     [/home/home/works/src-nix/nixpkgs/result-dev/lib/mysql]
                plugindir     [/nix/store/w9569b5rpvnma3iz55il9y6hwbpi2sgq-mariadb-client-10.3.16-dev/lib/mysql/plugin]
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63355
base-commit: eddd2f88bc82c28c84340d3c31a7582fc2a6cb54
