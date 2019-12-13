From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 22:14:11 +0000
Message-ID: <75592.rc357853754@nixpkgs.nixlore.dev>
In-Reply-To: <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev> <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#discussion_r357853754
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -82,10 +89,12 @@ pkgs.stdenv.mkDerivation {
> [...]
> +        EXT2FS_NO_MTAB_OK=yes resize2fs ./$img -f $size
>        )
>  
>        # And a final fsck, because of the previous truncating.
> -      fsck.ext4 -n -f $out
> +      fsck.ext4 -n -f ./$img
> +
> +      bzip2 -c ./$img > $out

Could we add a `echo "Compressing image..."` so the end-user knows it's not stuck at fsck? Especially considering the length of time it's actually compressing.
