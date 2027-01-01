From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Fri, 01 Jan 2027 04:15:44 +0000
Message-ID: <601444.rc5114612644@nixpkgs.nixlore.dev>
In-Reply-To: <601444.rc5112740378@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.rc5112740378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5114612644
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/nix-prefetch-torrent b/pkgs/build-support/fetchtorrent/nix-prefetch-torrent
> @@ -0,0 +1,279 @@
> [...]
> +hash_algo="${NIX_HASH_ALGO:-"sha256"}"
> +hash_format="${hashFormat:-"--base32"}"
> +final_path=
> +final_config=
> +
> +# If the hash was given, a file with that hash may already be in the store.
> +if [ -n "$exp_hash" ]; then
> +	final_path=$(nix-store --print-fixed-path "${recursive_hash:+--recursive}" "$hash_algo" "$exp_hash" "$name")

I don’t think we can remove it if `recursiveHash ? true` is an argument to `pkgs/build-support/fetchtorrent/default.nix`. I thought we wanted to replicate as many flags as possible? With the ability to `flatten ? null`, & the flatten scripts, I think you could technically end with a file instead of a directory.

…& as an aside, Nixpkgs wants remove `flatten`, which I already have a use case for :( which is is seeding the result from the Nix store to not have 2 copies on disk.
