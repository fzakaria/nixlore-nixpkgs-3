From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 24 Jul 2019 07:54:25 +0000
Message-ID: <63799.rc306673332@nixpkgs.nixlore.dev>
In-Reply-To: <63799.rc306633793@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.rc306633793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306673332
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-wal-receiver.nix b/nixos/modules/services/backup/postgresql-wal-receiver.nix
> @@ -0,0 +1,203 @@
> [...]
> +        Restart = "always";
> +        RestartSec = 5;
> +      };
> +
> +      inherit (config) environment;
> +
> +      preStart = ''
> +        mkdir -p ${escapeShellArg config.directory}

Replaced.
