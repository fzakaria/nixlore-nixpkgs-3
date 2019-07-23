From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Tue, 23 Jul 2019 20:05:12 +0000
Message-ID: <63799.rc306508099@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306508099
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -0,0 +1,75 @@
> +import ./make-test.nix ({ pkgs, ...}:
> +
> +let
> +  postgresqlPackage = pkgs.postgresql_11;

I've performed a test over PG 9.6 and 9.4

For 9.6 I had to add
```
        max_wal_senders = 10
        max_replication_slots = 10
```
to extraConfig for that to work. Maybe let's include unconditionally?

For 9.4 it didn't work at all:
```
LOG:  invalid value for parameter "wal_level": "replica"
HINT:  Available values: minimal, archive, hot_standby, logical.
```
