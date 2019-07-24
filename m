From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 24 Jul 2019 03:29:53 +0000
Message-ID: <63799.rc306614787@nixpkgs.nixlore.dev>
In-Reply-To: <63799.rc306508099@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.rc306508099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306614787
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -0,0 +1,75 @@
> +import ./make-test.nix ({ pkgs, ...}:
> +
> +let
> +  postgresqlPackage = pkgs.postgresql_11;

`max_wal_senders` and `max_replication_slots` added.

The `wal_level` option has been set to `archive` for backward compatibly, as it's an accepted alias for `replica` on newer versions.
