From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mariadb 10.1.16 fails to build on master
Date: Thu, 28 Jul 2016 14:06:31 +0000
Message-ID: <17340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17340
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since 55bd6da9fbd1f25b5aab94b045fbc89777d45b7b mariadb cannot build on the master branch of nixpkgs.

This commit updates mariadb from 10.1.9 to 10.1.16. I did not really investigate properl what is going on and I would prefer not to revert that since it brings security relates updates.
### Steps to reproduce

From a nixpkgs clone at master (62ba6b07f23dc4149d754aa92fed9d9e844c77fd in my test)

``` bash
$ nix-build -A mariadb
…
shrinking /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/mysql/plugin/sql_errlog.so
shrinking /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/mysql/plugin/qa_auth_interface.so
shrinking /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/mysql/plugin/cracklib_password_check.so
shrinking /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/mysql/plugin/server_audit.so
shrinking /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/mysql/plugin/ha_tokudb.so
shrinking /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/libmysqld.so.18
stripping (with flags -S) in /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib  /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/bin 
strip:/nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/lib/mysql/plugin/daemon_example.ini: File format not recognized
strip:/nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/bin/mysql_config: File format not recognized
patching script interpreter paths in /nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib
/nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/b4xk5zs6w92xnzg851idlh2380401id1-bash-4.3-p42/bin/sh"
cycle detected in the references of ‘/nix/store/nlp7fl5c2f3n53adjarla03b6db7r2h2-mariadb-10.1.16-lib’
error: build of ‘/nix/store/2gxkj9630w9dkysdd3r6ayr76y508cp3-mariadb-10.1.16.drv’ failed
```
## Technical details
- System: `16.03.1130.2568ee3 (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: 62ba6b07f23dc4149d754aa92fed9d9e844c77fd

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17340
