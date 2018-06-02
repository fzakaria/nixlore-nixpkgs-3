From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgressqlBackup delivers empty backup files
Date: Sat, 02 Jun 2018 10:06:05 +0000
Message-ID: <41388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41388
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to automatically back up a Postgresql database. However, using the `services.postgresqlBackup` option I get an empty backup file.

One thing I recognized is that all postgre command line tools fail when run locally as root. Any attempt to map root automatically to the postgres master user was unsuccessful so far. All utilities require the `-U postgres` option to work properly. For example `psql -l` fails with `psql: FATAL:  role "postgree" does not exist`, while `psql -l -U postgres` works. The  nixos test (`nixos/tests/postgresql.nix`) uses
`sudo -u postgres` and thus succeeds.

Note that this also affects the `mediawiki` submodule of `apache`. The data base initialization script fails until you add `-U postgres` to all the commands (or run it with `sudo -u postgres`).

Am I overlooking something in the postgre configuration? Or do the nixos modules need a patch? If the problem can be solved by adding the right options to the postgre `identMap` this should be mentioned somewhere in the module description or the manual.
I any case it is not good that the backup fails quietly. 

### Steps to reproduce
```
  services.postgresql = {
    enable = true;
    enableTCPIP = true;
    authentication = ''
      local all all trust
      local mediawiki mediawiki ident map=mediawiki-map
      host  all root 127.0.0.1/32 ident map=admin
      host  mediawiki mediawiki 127.0.0.1/32 ident map=mediawiki-map
    '';
    identMap = ''
      admin         root   postgre
      mediawiki-map root   mediawiki
      mediawiki-map wwwrun mediawiki
    '';
  };

  services.postgresqlBackup = {
    enable = true;
    location = "/srv/backup/wiki";
    databases = [ "mediawiki" ];
  };
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.03.git.41aeec9 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132545.c40fdcd26c2"`
 - PostgreSQL 9.6.8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41388
