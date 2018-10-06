From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Sat, 06 Oct 2018 11:08:35 +0000
Message-ID: <47922.rc223179182@nixpkgs.nixlore.dev>
In-Reply-To: <47922.patch.2a1fa9a1c98f@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev> <47922.patch.2a1fa9a1c98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#discussion_r223179182
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -35,15 +35,16 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = with stdenv.lib;
> -    [ "--with-munge=${munge}"
> -      "--with-ssl=${openssl.dev}"
> +    [ "--with-freeipmi=${freeipmi}"
>        "--with-hwloc=${hwloc.dev}"
> -      "--with-freeipmi=${freeipmi}"
> +      "--with-lz4=${lz4}"

Using the dev output here works: `--with-lz4=${lz4.dev}`. 
Would you mind also adding `"--with-zlib=${zlib}"` ?
