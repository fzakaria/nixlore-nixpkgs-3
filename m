From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql service doesn't work with package=mysql57
Date: Sun, 04 Nov 2018 09:12:39 +0000
Message-ID: <49732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49732
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If `services.mysql` is configured to use `pkgs.mysql57`, the `mysql` service fails to start, the logs contain:

```
Nov 04 07:56:12 misctests-rigel systemd[1]: Starting MySQL Server...
Nov 04 07:56:12 misctests-rigel kdg5ciqxdbc1gh8bk3brmy9j641xp8xx-unit-script-mysql-pre-start[11246]: mysql_install_db: [ERROR] unknown variable 'pid-file=/run/mysqld/mysqld.pid'
Nov 04 07:56:12 misctests-rigel kdg5ciqxdbc1gh8bk3brmy9j641xp8xx-unit-script-mysql-pre-start[11246]: 2018-11-04 07:56:12 [ERROR]   Unrecognized options
```

### Steps to reproduce

Place the following in NixOS configuration:

```
services.mysql.enable = true;
services.mysql.package = pkgs.mysql57;
```

Ensure that `/var/lib/mysql` does not exist.

Run `nixos-rebuild switch`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49732
