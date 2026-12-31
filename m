From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Thu, 31 Dec 2026 20:59:40 +0000
Message-ID: <601444.rc5112705993@nixpkgs.nixlore.dev>
In-Reply-To: <601444.patch.d03cfb15ccd6@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.patch.d03cfb15ccd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5112705993
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205940.fbxNT1tagwNvQsJh9ej_hWHHcLDNJbCvyQglSPtDG68@z>

> diff --git a/pkgs/build-support/fetchtorrent/nix-prefetch-torrent b/pkgs/build-support/fetchtorrent/nix-prefetch-torrent
> @@ -0,0 +1,279 @@
> [...]
> +		# Choose a random port & assert it’s free
> +		# WARNING: technically could port could be taken in a race with something
> +		# else, but let’s be practical
> +		port="$(shuf -n 1 -i 49152-65535)"
> +		if ! ss -H -lntu | awk '{print $5}' | grep -qE "[:.]$port$"; then
> +			break
> +		fi
> +	done

could we pick a random port like `fetchtorrent` does?
```suggestion
	port="$(shuf -n 1 -i 49152-65535)"
```
this lets us drop `gawk`, `gnugrep`, and most importantly `iproute2` (see comment belwo)
