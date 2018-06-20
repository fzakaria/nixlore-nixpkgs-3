From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 14:10:57 +0000
Message-ID: <42269.rc196794278@nixpkgs.nixlore.dev>
In-Reply-To: <42269.rc196704878@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.rc196704878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196794278
X-GitHub-Login: Baughn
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

Fixed the names.

I think the functions are quite a bit more readable than their contents, but that's not the only reason they exist. It's also to avoid duplicating the code. We might need to change some of this in the future, and it's good not having to change two places.

Note that the import systemd unit and the import-root-pool scripts had already diverged, so that isn't an academic concern.
