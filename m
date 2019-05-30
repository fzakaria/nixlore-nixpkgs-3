From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql litters $out/share directory
Date: Thu, 30 May 2019 02:45:20 +0000
Message-ID: <62235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62235
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

postgresql is littered with files in $out/share. They should go in $out/share/postgresql.

### Steps to reproduce

```
$ ls -1 /nix/store/rgnwfbhybj5zykg4fy38yd8f229ga44f-postgresql-9.6.12/share
conversion_create.sql
extension
information_schema.sql
pg_hba.conf.sample
pg_ident.conf.sample
pg_service.conf.sample
postgres.bki
postgres.description
postgres.shdescription
postgresql.conf.sample
psqlrc.sample
recovery.conf.sample
snowball_create.sql
sql_features.txt
system_views.sql
timezonesets
tsearch_data
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62235
