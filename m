From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Thu, 31 Dec 2026 21:13:27 +0000
Message-ID: <601444.rc5112785101@nixpkgs.nixlore.dev>
In-Reply-To: <601444.patch.d03cfb15ccd6@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.patch.d03cfb15ccd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5112785101
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231211327.70shLfjBIr-EU5QEWDykl40_GQXpw-t4HhbnVHTmRWk@z>

> diff --git a/pkgs/build-support/fetchtorrent/nix-prefetch-torrent b/pkgs/build-support/fetchtorrent/nix-prefetch-torrent
> @@ -0,0 +1,279 @@
> [...]
> +				echo "Error: config file must be valid JSON @ “$config_file”" >&2
> +				exit 1
> +			fi
> +		fi
> +	fi
> +
> +	tmp_home=$(realpath "$(mktemp -d --tmpdir nix-prefetch-torrent-XXXXXXXX)")
> +	tmp_torrent=$(realpath "$(mktemp -d --tmpdir nix-prefetch-torrent-out-XXXXXXXX)")

I think we should use `--name` (`$tmp/$name`) here so that the lookup on line 113 can find it after it's added to the store on line 249? Right now it seems like earlier downloads are never found because the store path is getting the temp dir's random name
