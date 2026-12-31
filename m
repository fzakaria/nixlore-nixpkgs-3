From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Thu, 31 Dec 2026 21:00:29 +0000
Message-ID: <601444.rc5112710731@nixpkgs.nixlore.dev>
In-Reply-To: <601444.patch.b8510835caa4@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.patch.b8510835caa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5112710731
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231210029.LQReED-SGFiMhSubTzIqNGbCH1XQPYVkiFHiJqwEPnE@z>

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -98,6 +101,18 @@ rec {
> [...]
> +  nix-prefetch-torrent =
> +    mkPrefetchScript "torrent" ../../../build-support/fetchtorrent/nix-prefetch-torrent
> +      [
> +        cacert
> +        gawk
> +        gnugrep
> +        gnused
> +        iproute2

`iproute2` is linux only, this seems to blocks evaluation on darwin and likely breaks `cabal2nix`, etc.
