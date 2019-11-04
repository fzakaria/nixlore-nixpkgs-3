From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grass: Fails to build with "MySQL includes directory [...] does not exist." on NixOS 19.09
Date: Mon, 04 Nov 2019 10:45:40 +0000
Message-ID: <72772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72772
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GRASS GIS fails to build on NixOS 19.09

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build nixpkgs.grass`

**Expected behavior**
The command builds GRASS and terminates successfully. (Exit code `0`)

**Observed behavior**
The command outputs
```
builder for '/nix/store/v8x81d41ym8c0yvb7p4i32rgznggh1ax-grass.drv' failed with exit code 1; last 10 log lines:
  checking for png_read_image in -lpng... yes
  checking whether to use PostgreSQL... yes
  checking for location of PostgreSQL includes... 
  checking for libpq-fe.h... yes
  checking for location of PostgreSQL library... /nix/store/1ra20pv1ywis5q9s1n31r2nivz07chh5-postgresql-9.6.15-lib/lib/
  checking for PQsetdbLogin in -lpq... yes
  checking for PQcmdTuples in -lpq... yes
  checking whether to use MySQL... yes
  checking for location of MySQL includes... /nix/store/wpwcramih0y4f4bip2j8fpi33n9kim94-mariadb-connector-c-2.3.7/include/mysql
  configure: error: *** MySQL includes directory /nix/store/wpwcramih0y4f4bip2j8fpi33n9kim94-mariadb-connector-c-2.3.7/include/mysql does not exist.
[0 built (1 failed)]
error: build of '/nix/store/v8x81d41ym8c0yvb7p4i32rgznggh1ax-grass.drv' failed
```
Exit code is `130`.

**Screenshots**
![Bildschirmfoto von 2019-11-04 11-40-47](https://user-images.githubusercontent.com/97746/68115134-f8705780-fef7-11e9-8f0e-554073aae57e.png)

**Additional context**

n/a

**Metadata**
Result of running `nix run nixpkgs.nix-info -c nix-info -m`:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - "grass"
# a list of nixos modules affected by the problem
module:
  # How do I find out?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72772
