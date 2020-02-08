From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: fall back to resize2fs -M if exact resize fails
Date: Sat, 08 Feb 2020 19:31:10 +0000
Message-ID: <79368.rc376729036@nixpkgs.nixlore.dev>
In-Reply-To: <79368.patch.db894cb8ce2b@nixpkgs.nixlore.dev>
References: <79368@nixpkgs.nixlore.dev> <79368.patch.db894cb8ce2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79368#discussion_r376729036
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -85,7 +85,11 @@ pkgs.stdenv.mkDerivation {
> [...]
>  
>          echo "Resizing from $blocks blocks to $size blocks. (~ $((size*blocksize/1024/1024))MiB)"
> -        EXT2FS_NO_MTAB_OK=yes resize2fs $img -f $size
> +        resize2fs $img -f $size || (
> +          echo "Failed, resizing to minimum allowed by resize2fs"
> +          fsck.ext4 -y -f $img
> +          resize2fs $img -M
> +        )

Prefer only resize once, with `-M`, rather than fail once, then doing it with `-M`.

This also means we might be able to remove some dead code around here, which is good, no?
