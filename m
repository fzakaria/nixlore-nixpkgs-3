From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 09:18:32 +0000
Message-ID: <42269.rc196704325@nixpkgs.nixlore.dev>
In-Reply-To: <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196704325
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -335,19 +353,24 @@ in
> [...]
>                esac
>              done
> -            ''] ++ (map (pool: ''
> +          ''] ++ (map (pool: (importLib {
> +            zpoolCmd = "zpool";
> +            awkCmd = "awk";
> +            inherit pool cfgZfs;
> +          }) + ''

Here you overwrite existing function if multiple pools are defined. Can you only define each function once?
