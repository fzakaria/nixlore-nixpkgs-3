From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb: mysql_config --include wrong on cache.nixos.org but not local build
Date: Fri, 22 Jun 2018 12:53:28 +0000
Message-ID: <42370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42370
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `mysql_config` binary in mariadb give a wrong include path when invoked with `--include`, the path to the store seems to be included twice (e.g. `/nix/store/xxx-mariadb-ver//nix/store/xxx-mariadb-ver/include/mysql`)

This only happens when mariadb is downloaded from cache.nixos.org, a local rebuild does not exhibit this behaviour ; with or without sandbox in my case.

Something seems wrong with the environment on the build farm, maybe? I couldn't figure what could impact this, it's almost as if the patch to the mariadb cmake build system isn't applied...

### Steps to reproduce

For example in 18.03 (this is the same in unstable channel currently, and did the same with the previous mariadb versino from 18.03 (`cvkcimp57mvgzzgzzxqqnfb4r2m5gw5q-mariadb-10.2.13`)):
```
$ nix-shell -p mariadb --run 'mysql_config --include'
-I/nix/store/w6721v686qic73xfsy2k46pxf31q0wl2-mariadb-10.2.13//nix/store/w6721v686qic73xfsy2k46pxf31q0wl2-mariadb-10.2.13/include/mysql -I/nix/store/w6721v686qic73xfsy2k46pxf31q0wl2-mariadb-10.2.13//nix/store/w6721v686qic73xfsy2k46pxf31q0wl2-mariadb-10.2.13/include/mysql/mysql
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132748.68e02f8ff21 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132748.68e02f8ff21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42370
