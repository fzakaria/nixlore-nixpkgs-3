From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document Postgresql upgrade
Date: Sat, 18 Apr 2015 21:59:02 +0000
Message-ID: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. set `services.postgresql.package` to newer version
2. change `services.postgresql.dataDir` to different directory as `/var/db/postgresql/9.4/`
3. run `pg_upgrade -b /nix/store/5b319y5k0p270a0mq16s6gl7jq5kgmjx-postgresql-9.2.9/bin -B /nix/store/47i5wmdyqjjxc6cj6g6mhsrg0ywzynl6-postgresql-9.4beta3/bin -d /var/db/postgresql/ -D /var/db/postgresql/9.4` under postgresql user

Output I get:

```
Performing Consistency Checks
-----------------------------
Checking cluster versions                                   ok

connection to database failed: FATAL:  role "postgres" does not exist
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7454
