From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgis doesn't build
Date: Thu, 05 May 2016 03:58:44 +0000
Message-ID: <15236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15236
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using master, postgis fails to build because it can't find postgresql makefiles via pgxs
### Steps to reproduce

``` bash
$ nix-build  . -A postgis
....
   checking for pg_config... /nix/store/q6y6cav5map2m1z2lqh0s29bf29j5gn8-postgresql-9.5.1/bin/pg_config
configure: error: the PGXS Makefile /nix/store/czdlgjgmy6iw1sy0r5kzxjw8xxi7cn9h-postgresql-9.5.1-lib/lib/pgxs/src/makefiles/pgxs.mk cannot be found. Please install the PostgreSQL server development packages and re-run configure.
builder for ‘/nix/store/34qa65505j29bgm5qacy4774dld3zxb9-postgis-2.2.1.drv’ failed with exit code 1
error: build of ‘/nix/store/34qa65505j29bgm5qacy4774dld3zxb9-postgis-2.2.1.drv’ failed
```
## Technical details

For some reason, with the last version postgresql pg_config reports extension as being in the `lib` output, but the nix expression is moving the makefiles to `out`. This would be easy to fix, just buy moving makefiles to `lib` instead, but the problem is the makefiles maintain a reference to the `out` path, so we would end up with circular dependencies.

A fix, I believe, but I don't fully understand this, would be finding a way to make pg_config from postgresql package, report pgxs in `out` instead of `lib`, as it was the case with the previous version of the package.

If somebody can point me in the right direction, I can provide a patch. 
- Nixpkgs version: "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15236
