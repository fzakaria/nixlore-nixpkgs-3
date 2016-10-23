From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Solidity compiler to latest version
Date: Sun, 23 Oct 2016 16:03:23 +0000
Message-ID: <19697.rc84598712@nixpkgs.nixlore.dev>
In-Reply-To: <19697.rc84313503@nixpkgs.nixlore.dev>
References: <19697@nixpkgs.nixlore.dev> <19697.rc84313503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19697#discussion_r84598712
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -1,16 +1,20 @@
> [...]
>      repo = "solidity";
>      rev = "v${version}";
> -    sha256 = "1cynqwy8wr63l3l4wv9z6shhcy6lq0q8pbsh3nav0dg9qgj9sg57";
> +    sha256 = "1d5x3psz8a9z9jnm30aspfvrpd9kblr14cn5vyl21p27x2vdlzr4";
>    };
>  
> +  patchPhase = ''
> +    echo >commit_hash.txt af6afb0415761b53721f89c7f65064807f41cbd3

OK, thanks. Still want to use `writeText` @NeQuissimus?
