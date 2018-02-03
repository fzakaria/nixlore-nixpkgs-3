From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sat, 03 Feb 2018 23:13:39 +0000
Message-ID: <34559.rc165828229@nixpkgs.nixlore.dev>
In-Reply-To: <34559.rc165821329@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.rc165821329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165828229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -75,6 +79,45 @@ in
> [...]
> +          7. Rename the old dataset and the new one:
> +                zfs rename zpool/root zpool/rootOLD
> +                zfs rename zpool/rootNEW zpool/root
> +          8. That should allow to boot Nixos already with new format. If you
> +          other encrypted mounts, you will probably need to convert them to new
> +          format as well first.
> +          If you have encrypted your root dataset you will need to nuke it
> +          and re-create completely anew.

I propose to invert option instead to help users to migrate: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165828101
