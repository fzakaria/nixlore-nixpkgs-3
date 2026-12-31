From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Thu, 31 Dec 2026 21:06:12 +0000
Message-ID: <601444.rc5112747856@nixpkgs.nixlore.dev>
In-Reply-To: <601444.patch.582444f8c13e@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.patch.582444f8c13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5112747856
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231210612.M6oErj14Ru0U9yl7_FA5Z-FKZ3YJr1Ku6p8JxdWscGs@z>

> diff --git a/pkgs/build-support/fetchtorrent/nix-prefetch-torrent b/pkgs/build-support/fetchtorrent/nix-prefetch-torrent
> @@ -0,0 +1,279 @@
> [...]
> +			exit 1
> +			;;
> +	esac
> +
> +	hash="$(nix-hash --type "$hash_algo" "$hash_format" "$tmp_torrent")"
> +	final_path=$(nix-store --add-fixed "${recursive_hash:+--recursive}" "$hash_algo" "$tmp_torrent")
> +
> +	if [ -n "$exp_hash" ] && [ "$exp_hash" != "$hash" ]; then

`nix-prefetch-git` converts both of these with `nix-hash --to-sri` before checking iirc
