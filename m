From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] V8 6.2.414.15
Date: Mon, 25 Sep 2017 16:37:10 +0000
Message-ID: <29726.c331939230@nixpkgs.nixlore.dev>
In-Reply-To: <29726@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726#issuecomment-331939230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build php-v8 in my case:

```
yes
checking whether to enable PDO support... yes
checking for mysql_commit in -lmysqlclient_r... checking for PDO_DBLIB support via FreeTDS... no
checking for Firebird support for PDO... no
checking for MySQL support for PDO... yes
checking for MySQL UNIX socket location... no
checking for mysql_config... /nix/store/3qmydxbzx7wvs759gslm744bqzp6zaq4-mariadb-client-10.1.25-dev/bin/mysql_config
checking for mysql_commit in -lmysqlclient_r... yes
checking for PDO includes... checking for PDO includes... /tmp/nix-build-php-7.0.22.drv-0/php-7.0.22/ext
checking Oracle OCI support for PDO... no
yes
checking for ODBC v3 support for PDO... no
checking for PostgreSQL support for PDO... yes
checking for pg_config... not found
configure: error: Cannot find libpq-fe.h. Please specify correct PostgreSQL installation path
checking for PDO includes... checking for PDO includes... /tmp/nix-build-php-7.1.8.drv-0/php-7.1.8/ext
checking Oracle OCI support for PDO... no
checking for ODBC v3 support for PDO... no
checking for PostgreSQL support for PDO... yes
checking for pg_config... not found
configure: error: Cannot find libpq-fe.h. Please specify correct PostgreSQL installation path
builder for ‘/nix/store/ab6yxiazghxp6l85hzv446n4dyi5pip8-php-7.0.22.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/w7ssz0dg86kaa510lv51d04g9k5ksahb-php-v8-0.1.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fnkqls86z8d3y8p12jjnk4jafaw6wg2i-php-v8js-1.4.1.drv’: 1 dependencies couldn't be built
builder for ‘/nix/store/p6ni55z6kvl0k12zhwi97lqvm5s5z7cz-php-7.1.8.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/k6rm6y30dz6la2d2kxkrg464xy60v6rk-php-v8-0.1.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/93ps150nzvjw56rlhllykwincc4a1rjf-php-v8js-1.4.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/93ps150nzvjw56rlhllykwincc4a1rjf-php-v8js-1.4.1.drv’, ‘/nix/store/fnkqls86z8d3y8p12jjnk4jafaw6wg2i-php-v8js-1.4.1.drv’, ‘/nix/store/k6rm6y30dz6la2d2kxkrg464xy60v6rk-php-v8-0.1.9.drv’, ‘/nix/store/w7ssz0dg86kaa510lv51d04g9k5ksahb-php-v8-0.1.9.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
The invocation of "nix-shell --keep-going -j4 --option build-use-sandbox true -p php71Packages.v8 -p php70Packages.v8js -p php70Packages.v8 -p php71Packages.v8js -p gn -p v8_6_x" failed
$ git worktree prune
nix-review 29726  38.58s user 4.94s system 7% cpu 10:06.03 total
```
