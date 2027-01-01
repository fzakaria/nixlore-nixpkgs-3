From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Fri, 01 Jan 2027 04:17:59 +0000
Message-ID: <601444.rc5114619858@nixpkgs.nixlore.dev>
In-Reply-To: <601444.rc5112742371@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.rc5112742371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5114619858
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/nix-prefetch-torrent b/pkgs/build-support/fetchtorrent/nix-prefetch-torrent
> @@ -0,0 +1,279 @@
> [...]
> +		*)
> +			echo "Error: invalid backend “$backend”" >&2
> +			exit 1
> +			;;
> +	esac
> +
> +	hash="$(nix-hash --type "$hash_algo" "$hash_format" "$tmp_torrent")"
> +	final_path=$(nix-store --add-fixed "${recursive_hash:+--recursive}" "$hash_algo" "$tmp_torrent")

removed straight quotation marks here too
