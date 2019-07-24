From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 24 Jul 2019 03:28:37 +0000
Message-ID: <63799.rc306614602@nixpkgs.nixlore.dev>
In-Reply-To: <63799.rc306518539@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.rc306518539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306614602
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -0,0 +1,210 @@
> [...]
> +          When the replication client of <command>pg_receivewal</command> is configured on the server as a synchronous standby,
> +          then using a replication slot will report the flush position to the server, but only when a WAL file is closed.
> +          Therefore, that configuration will cause transactions on the primary to wait for a long time and effectively not work satisfactorily.
> +          The option <option>synchronous</option> must be specified in addition to make this work correctly.
> +        '';
> +      };
> +
> +      synchronous = mkOption {

I've removed the `noSync` option as it was meant for testing only.
The user can still use it through the added `extraArgs` option.
