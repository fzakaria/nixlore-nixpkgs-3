From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MariaDB's 0.2.13 mysql_config outputting wrong include paths
Date: Fri, 04 May 2018 18:49:51 +0000
Message-ID: <39984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39984
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The mysql_config tool generates wrong include paths:

`/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13//nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql` => `/nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/include/mysql/mysql`

### Steps to reproduce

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

## Nixpkgs Version

18.03

cc @globin @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39984
