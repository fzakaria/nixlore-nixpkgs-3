From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sat, 03 Feb 2018 23:08:07 +0000
Message-ID: <34559.rc165828101@nixpkgs.nixlore.dev>
In-Reply-To: <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165828101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -75,6 +79,23 @@ in
>            '';
>        };
>  
> +      enableCryptoStability = mkOption {
> +        type = types.bool;
> +        default = false;

Options should be inverted here and provide an option to use the old version instead. We want new users to receive the new version by default - otherwise they have to migrate later.
Therefore, `enableCryptoStability` should be named `enableLegacyCryptoVersion`.
