From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 22:08:34 +0000
Message-ID: <65245.rc307042338@nixpkgs.nixlore.dev>
In-Reply-To: <65245.rc306634333@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.rc306634333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r307042338
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -306,8 +346,9 @@ in
>                ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
>                  "${cfg.dataDir}/recovery.conf"
>              ''}
> +            chmod ${dirMode} "${cfg.dataDir}"

@pacien ok, I made it optional. Now `groupAccess` is tristate with `null` being "don't change mask" (previous behavior).
