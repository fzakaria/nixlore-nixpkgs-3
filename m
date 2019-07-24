From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 24 Jul 2019 05:37:31 +0000
Message-ID: <63799.rc306633793@nixpkgs.nixlore.dev>
In-Reply-To: <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev> <63799.patch.e268038df1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#discussion_r306633793
X-GitHub-Login: danbst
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

replace this with `tmpfiles.rules`. We are actively removing `preStart` options which are only used to create directories.

https://github.com/NixOS/nixpkgs/pull/56265/files
