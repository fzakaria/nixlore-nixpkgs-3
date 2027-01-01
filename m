From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Fri, 01 Jan 2027 04:00:11 +0000
Message-ID: <601444.rc5114561226@nixpkgs.nixlore.dev>
In-Reply-To: <601444.rc5112705993@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.rc5112705993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5114561226
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

This does match what the FOD is doing, but it still seems a bit brittle to spin the roulette on ports
