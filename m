From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MySQL Service breaks on 5.7 due to `unknown variable 'pid-file`
Date: Tue, 02 May 2017 00:37:24 +0000
Message-ID: <25418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25418
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
zoidberg> ● mysql.service - MySQL Server
zoidberg>    Loaded: loaded (/nix/store/q256611xkpigpn61qj2ndslza7ggyfha-unit-mysql.service/mysql.service; enabled; vendor preset: enabled)
zoidberg>    Active: failed (Result: exit-code) since Tue 2017-05-02 00:31:54 UTC; 42ms ago
zoidberg>   Process: 30675 ExecStartPre=/nix/store/qw60rdjv0wbgfdbmcqm2syng142fjnn2-unit-script/bin/mysql-pre-start (code=exited, status=1/FAILURE)
zoidberg> 
zoidberg> May 02 00:31:54 zoidberg systemd[1]: Starting MySQL Server...
zoidberg> May 02 00:31:54 zoidberg mysql-pre-start[30675]: mysql_install_db: [ERROR] unknown variable 'pid-file=/run/mysqld/mysqld.pid'
zoidberg> May 02 00:31:54 zoidberg mysql-pre-start[30675]: 2017-05-02 00:31:54 [ERROR]   Unrecognized options
zoidberg> May 02 00:31:54 zoidberg systemd[1]: mysql.service: Control process exited, code=exited status=1
zoidberg> May 02 00:31:54 zoidberg systemd[1]: Failed to start MySQL Server.
zoidberg> May 02 00:31:54 zoidberg systemd[1]: mysql.service: Unit entered failed state.
zoidberg> May 02 00:31:54 zoidberg systemd[1]: mysql.service: Failed with result 'exit-code'.
```

### Steps to reproduce

```
      mysql = {
        enable = true;
        package = pkgs.mysql55;
      };
```

## Technical details

`17.03.981.a7ebf59aa7`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25418
