From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Tue, 23 Jul 2019 20:39:41 +0000
Message-ID: <63799.rc306522283@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306522283
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -0,0 +1,210 @@
> [...]
> +      users.postgresql-wal-receiver = {
> +        description = "PostgreSQL WAL receiver";
> +        group = "postgresql-wal-receiver";
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    assertions = concatLists (attrsets.mapAttrsToList (name: config: [

while we are here, we can include `${name}` into assertion messages.
