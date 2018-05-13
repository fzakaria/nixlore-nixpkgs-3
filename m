From: "edermi" <edermi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tt-rss: Postgres database connection fails
Date: Sun, 13 May 2018 13:13:20 +0000
Message-ID: <40437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40437
X-GitHub-Login: edermi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, I'm trying to set up tt-rss on nixos 18.03 but I'm running into issues.
From the tt-rss.service.log: 

```
May 13 14:50:25 pluto tt-rss-pre-start[26663]: Password for user tt_rss:
May 13 14:50:25 pluto tt-rss-pre-start[26663]: psql: fe_sendauth: no password supplied
May 13 14:50:25 pluto sudo[26682]: pam_unix(sudo:session): session closed for user tt_rss
```
The tt-rss-pre-start script tries the following before failing:
```
exists=$(PGPASSWORD=redacted \
/nix/store/clr0n3a2w4dq8wpba27mqvjaq2jhksgk-sudo-1.8.22/bin/sudo -u tt_rss /nix/store/jacaxm8rhwb2l9n7kvk8bf5j53mzcd9g-postgresql-10.3/bin/psql \
  -U tt_rss \
  -h localhost --port 5432 \
  -c 'select count(*) > 0 from pg_tables where tableowner = user' \
  tt_rss \
| tail -n+3 | head -n-2 | sed -e 's/[ \n\t]*//')
```
It seems that the PGPASSWORD variable is not used at all. The reason is probably that [sudo doesn't preserve the environment](https://serverfault.com/questions/526170/psql-fe-sendauth-no-password-supplied). Using sudo -E works (tested), defining the environment variable inside the sudo call should also work according to stackoverflow answers.

### Steps to reproduce
```
[...]
services.postgresql = {
    enable = true;
    package = pkgs.postgresql100;
    initialScript = pkgs.writeText "ttrss_DB_init_Script" ''
      CREATE ROLE tt_rss WITH LOGIN PASSWORD 'redacted' CREATEDB;
      CREATE DATABASE tt_rss;
      GRANT ALL PRIVILEGES ON DATABASE tt_rss TO tt_rss;
    '';
  };

services.tt-rss = {
    enable = true;
    selfUrlPath = "https://rss.mydomain.com";
    root = "/var/www/tt-rss";
    virtualHost = "rss";
    database = {
      type = "pgsql";
      host = "localhost";
      name = "tt_rss";
      user = "tt_rss";
      password = "redacted";
    };
  };
[...]
```

## Technical details
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132336.ef74cafd3e5 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132336.ef74cafd3e5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40437
