From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sat, 03 Feb 2018 18:21:27 +0000
Message-ID: <34559.rc165821329@nixpkgs.nixlore.dev>
In-Reply-To: <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165821329
X-GitHub-Login: grahamc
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

IMO, this should _not_ be in the option description. The option description should specify what it does and the caveat about backwards compatibility, but then link elsewhere for migration details.
