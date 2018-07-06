From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: messed up interpreter paths in mariadb
Date: Fri, 06 Jul 2018 00:30:09 +0000
Message-ID: <43091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43091
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`/var/empty/bin/perl` is getting set as the interpreter path for mysqlaccess in the mariadb package.

### Steps to reproduce

```
$ nix-shell -p mariadb --run mysqlaccess
/tmp/nix-shell-16275-0/rc: /nix/store/49z7dlzj4ylbvzf5gbi1zm9vh1c9iygi-mariadb-10.2.13/bin/mysqlaccess: /var/empty/bin/perl: bad interpreter: No such file or directory
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.03pre-git (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.03.132229.7cbf6ca1c84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43091
