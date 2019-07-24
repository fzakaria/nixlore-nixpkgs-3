From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 05:40:06 +0000
Message-ID: <65245.rc306634333@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r306634333
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -306,8 +346,9 @@ in
>                ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
>                  "${cfg.dataDir}/recovery.conf"
>              ''}
> +            chmod ${dirMode} "${cfg.dataDir}"

Is it necessary to re-apply the mode at each startup?
If so, this should perhaps be applied recursively.
This might be a costly operation on big databases though.
