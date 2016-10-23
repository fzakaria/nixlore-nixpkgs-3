From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Solidity compiler to latest version
Date: Sun, 23 Oct 2016 14:39:54 +0000
Message-ID: <19697.rc84597378@nixpkgs.nixlore.dev>
In-Reply-To: <19697.rc84313503@nixpkgs.nixlore.dev>
References: <19697@nixpkgs.nixlore.dev> <19697.rc84313503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19697#discussion_r84597378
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

a) Without it, I get this error:

```
CMake Error at cmake/scripts/buildinfo.cmake:52 (message):
  Unable to determine commit hash.  Either compile from within git repository
  or supply a file called commit_hash.txt
```

b) How would I do that? It needs to be in the source directory while building. I don't know enough about Nix to figure out how to do that. I tried this and it didn't work:

```
  commitHashFile = pkgs.writeText "commit_hash.txt"
    "af6afb0415761b53721f89c7f65064807f41cbd3";
```
