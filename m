From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Fri, 01 Jan 2027 04:09:33 +0000
Message-ID: <601444.rc5114592449@nixpkgs.nixlore.dev>
In-Reply-To: <601444.rc5112740378@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.rc5112740378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5114592449
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101040933.Zf_su2NU2-rbAbLcwouyAZ73vjC_BuK7NpVCfQXkC2w@z>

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

Oh derp. That’s overcorrecting quotation marks… cleaned up.
