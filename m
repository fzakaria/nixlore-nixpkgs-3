From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 23:55:16 +0000
Message-ID: <23026.rc111651345@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111651345
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,108 @@
> [...]
> +    $mountPoint/nix/var/nix/profiles \
> +    $mountPoint/nix/var/nix/db \
> +    $mountPoint/nix/var/log/nix/drvs
> +
> +mkdir -m 1775 -p $mountPoint/nix/store
> +
> +# TODO: move this back
> +# chown @root_uid@:@nixbld_gid@ $mountPoint/nix/store

I welcome thoughts about this. My sense is that it should go into `nixos-install`, but I'm not sure.
