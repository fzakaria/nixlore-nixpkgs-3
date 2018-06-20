From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 09:20:13 +0000
Message-ID: <42269.rc196704878@nixpkgs.nixlore.dev>
In-Reply-To: <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196704878
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -58,6 +58,24 @@ let
> [...]
> +        return 1
> +      fi
> +    }
> +    imported() {
> +      "${zpoolCmd}" list "${pool}" >/dev/null 2>/dev/null
> +    }
> +    import() {
> +      "${zpoolCmd}" import -d "${cfgZfs.devNodes}" -N $ZFS_FORCE "${pool}"

I would recommend to rename `ready` to `zpool-ready`, which takes the pool name as the first argument.
It would be actually more readable if the other functions would be inline, since the commands are not much more complex  then there replacement.
