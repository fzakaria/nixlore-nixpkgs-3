From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sun, 04 Feb 2018 07:04:03 +0000
Message-ID: <34559.rc165835428@nixpkgs.nixlore.dev>
In-Reply-To: <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165835428
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -75,6 +79,27 @@ in
> [...]
>        };
>  
> +      enableLegacyCrypto = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enabling this option will allow you to continue to use the old format for
> +          encrypted datasets. With the inclusion of stabiity patches the format of

s/stabiity/stability/
