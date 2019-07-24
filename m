From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 24 Jul 2019 03:33:02 +0000
Message-ID: <63799.rc306615272@nixpkgs.nixlore.dev>
In-Reply-To: <63799.rc306524956@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.rc306524956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306615272
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -0,0 +1,210 @@
> [...]
> +  };
> +
> +  config = let
> +    receivers = config.services.postgresqlWalReceiver.receivers;
> +  in mkIf (receivers != { }) {
> +    users = {
> +      groups.postgresql-wal-receiver = { };
> +      users.postgresql-wal-receiver = {

> StackOverflow says better stick to short usernames. Something like walreceiver would be fine, what do you think?

Indeed. I've modified the user and group accordingly. The user's description should be enough.

> And also, if it is possible to implement master-slave replication using this module, maybe the running user should be configurable? 

This program and module are solely for proper WAL archiving.
Making the user and group configurable might be useful but I cannot think of a real use-case.

> In test you explicitly do chown -R postgres:postgres, but it may not strictly required.

Indeed, but on a real setup, the WAL receiver would run on a separate machine and the restoration would have used a copy of the log.
