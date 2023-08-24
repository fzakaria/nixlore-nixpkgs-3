From: "thelissimus" <thelissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.postgresql does not work without local authentication
Date: Thu, 24 Aug 2023 07:00:02 +0000
Message-ID: <1735.c1691116471@nixpkgs.nixlore.dev>
In-Reply-To: <1735@nixpkgs.nixlore.dev>
References: <1735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1735#issuecomment-1691116471
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still a problem even with PostgreSQL 15.4

Config:

```nix
services.postgresql.authentication = pkgs.lib.mkOverride 10 ''
  host all all 127.0.0.1/32 trust
  host all all ::1/128      trust
'';
```

`journalctl` logs:

```
Aug 24 11:55:21 nixos postgres[43915]: [43915] LOG:  starting PostgreSQL 15.4 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 12.2.0, 64-bit
Aug 24 11:55:21 nixos postgres[43915]: [43915] LOG:  listening on IPv4 address "0.0.0.0", port 5432
Aug 24 11:55:21 nixos postgres[43915]: [43915] LOG:  listening on IPv6 address "::", port 5432
Aug 24 11:55:21 nixos postgres[43915]: [43915] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
Aug 24 11:55:21 nixos postgres[43918]: [43918] LOG:  database system was shut down at 2023-08-24 06:55:20 GMT
Aug 24 11:55:21 nixos postgres[43915]: [43915] LOG:  database system is ready to accept connections
Aug 24 11:55:21 nixos postgres[43924]: [43924] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:21 nixos postgres[43927]: [43927] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:21 nixos postgres[43932]: [43932] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:22 nixos postgres[43935]: [43935] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:22 nixos postgres[43938]: [43938] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:22 nixos postgres[43941]: [43941] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:22 nixos postgres[43944]: [43944] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:22 nixos postgres[43947]: [43947] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
Aug 24 11:55:22 nixos postgres[43950]: [43950] FATAL:  no pg_hba.conf entry for host "[local]", user "postgres", database "postgres", no encryption
```
