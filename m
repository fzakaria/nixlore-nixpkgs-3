From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Tue, 23 Jul 2019 20:52:19 +0000
Message-ID: <63799.rc306527490@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306527490
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -0,0 +1,210 @@
> [...]
> +      script = let
> +        receiverCommand = postgresqlPackage:
> +         if (versionAtLeast postgresqlPackage.version "10")
> +           then "${postgresqlPackage}/bin/pg_receivewal"
> +           else "${postgresqlPackage}/bin/pg_receivexlog";
> +      in ''
> +        ${receiverCommand config.postgresqlPackage} \
> +          --no-password \

a generic `extraArgs` would be great here, some new flags may be added in future to this command.

Maybe similar to https://github.com/NixOS/nixpkgs/pull/65245/commits/7e4e37fff4cd97cc7fed26c9e1060761ed1379a7
