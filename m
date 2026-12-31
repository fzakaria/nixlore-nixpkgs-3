From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Thu, 31 Dec 2026 21:04:44 +0000
Message-ID: <601444.rc5112740378@nixpkgs.nixlore.dev>
In-Reply-To: <601444.patch.a04424ebc38f@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.patch.a04424ebc38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5112740378
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231210444.XvvTulmkbWk-YrQXJtfrA824txtBhrl_hnieezq9Fis@z>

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

`"${recursive_hash:+--recursive}"` becomes an empty argument and this fails with `unknown hash algorithm ''` whenever you pass `--flat-hash`. The output is always a directory, right? Should we just remove `--flat-hash`?
