From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: akonadi fails to build on latest unstable
Date: Fri, 19 Jan 2018 00:31:57 +0000
Message-ID: <34032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34032
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
/tmp/nix-build-akonadi-17.12.1.drv-0/akonadi-17.12.1/src/server/storage/dbconfigpostgresql.cpp: In member function 'virtual bool Akonadi::Server::DbConfigPostgresql::init(QSettings&)':
/tmp/nix-build-akonadi-17.12.1.drv-0/akonadi-17.12.1/src/server/storage/dbconfigpostgresql.cpp:72:43: error: 'NIXPKGS_POSTGRES_INITDB' was not declared in this scope
         defaultInitDbPath = QLatin1String(NIXPKGS_POSTGRES_INITDB);
                                           ^~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-akonadi-17.12.1.drv-0/akonadi-17.12.1/src/server/storage/dbconfigpostgresql.cpp:92:33: error: 'NIXPKGS_POSTGRES_PG_CTL' was not declared in this scope
     mServerPath = QLatin1String(NIXPKGS_POSTGRES_PG_CTL);
                                 ^~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [src/server/CMakeFiles/libakonadiserver.dir/build.make:1546: src/server/CMakeFiles/libakonadiserver.dir/storage/dbconfigpostgresql.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1316: src/server/CMakeFiles/libakonadiserver.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

Cc: @gnidorah @adisbladis @bkchr 

### Steps to reproduce

Try to install something that needs akonadi.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.13, NixOS, 18.03.git.9e0c8510f83M (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - channels(peter): `""`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34032
