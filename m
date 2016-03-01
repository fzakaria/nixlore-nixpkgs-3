From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firebird cp1251 error
Date: Tue, 01 Mar 2016 10:32:38 +0000
Message-ID: <13589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13589
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: `Linux nixos 3.18.26 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux`
- System: `15.09.1076.9220f03 (Dingo)`
- Nix version: `nix-env (Nix) 1.10`
- Nixpkgs version: `15.09.1076.9220f03`
## Describe your issue here

Unable to connect to database with encoding cp1251

``` bash
[root@nixos:~]# isql /var/db/firebird/data/fortest.fdb -u sysdba -p masterkey
Statement failed, SQLSTATE = 2C000
CHARACTER SET WIN1251 is not installed
-At trigger 'TRIGGER_ON_CONNECT' line: 19, col: 1
Use CONNECT or CREATE DATABASE to specify a database
```

``` bash
[root@nixos:~]# nix-env -q
firebird-2.5.2.26540-0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13589
