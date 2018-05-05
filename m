From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: Fix mariadb_config include path.
Date: Sat, 05 May 2018 15:13:37 +0000
Message-ID: <40007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40007
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #39984.

###### Motivation for this change

This PR fixes the include paths exposed by mysql_config.

###### From

```
mysql_config 
Usage: /nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/bin/mysql_config [OPTIONS]
Options:
        --cflags         [-I/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13//nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql -I/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13//nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql/mysql]
        --include        [-I/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13//nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql -I/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13//nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql/mysql]
        --libs           [-L/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/lib/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --libs_r         [-L/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/lib/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --plugindir      [/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/lib/mysql/plugin]
        --socket         [/run/mysqld/mysqld.sock]
        --port           [3306]
        --version        [10.2.13]
        --libmysqld-libs [-L/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/lib  -lmysqld -lpthread -lz -lm -ldl -lssl -lcrypto -lpcre -lcrypt -llz4 -llzo2 -llzma -lbz2 -laio -lnuma -lsystemd]
        --variable=VAR   VAR is one of:
                pkgincludedir [/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql]
                pkglibdir     [/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/lib]
                plugindir     [/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/lib/mysql/plugin]
```

###### To

```
 ./result/bin/mysql_config                                                                                         ninjatrappeur@thinkpad-nix
Usage: ./result/bin/mysql_config [OPTIONS]
Options:
        --cflags         [-I/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/include/mysql -I/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/include/mysql/mysql]
        --include        [-I/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/include/mysql -I/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/include/mysql/mysql]
        --libs           [-L/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/lib/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --libs_r         [-L/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/lib/ -lmariadb -lz -ldl -lm -lpthread -lssl -lcrypto]
        --plugindir      [/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/lib/mysql/plugin]
        --socket         [/run/mysqld/mysqld.sock]
        --port           [3306]
        --version        [10.2.12]
        --libmysqld-libs [-L/home/ninjatrappeur/Code/nixpkgs/result/lib/mysql  -lmysqld -lpthread -lz -lm -ldl -lssl -lcrypto -lpcre -lcrypt -llz4 -llzo2 -llzma -lbz2 -laio -lnuma -lsystemd]
        --variable=VAR   VAR is one of:
                pkgincludedir [/home/ninjatrappeur/Code/nixpkgs/result/include/mysql]
                pkglibdir     [/home/ninjatrappeur/Code/nixpkgs/result/lib/mysql]
                plugindir     [/nix/store/xmgdzlkd3c53q1fnyafkcfpay9q27zh5-mariadb-10.2.12/lib/mysql/plugin]

```

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @vcunat @globin @ekaitz-zarraga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40007
base-commit: 7be2768a9c4ab16f5974538aa60fbe1766f1cdc9
