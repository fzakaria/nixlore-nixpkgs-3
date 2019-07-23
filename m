From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Tue, 23 Jul 2019 20:46:06 +0000
Message-ID: <63799.rc306524956@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306524956
X-GitHub-Login: danbst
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

[StackOverflow](https://serverfault.com/questions/294121/what-is-the-maximum-username-length-on-current-gnu-linux-systems) says better stick to short usernames. Something like `walreceiver` would be fine, what do you think?

And also, if it is possible to implement master-slave replication using this module, maybe the running user should be configurable? In test you explicitly do `chown -R postgres:postgres`, but it may not strictly required.
