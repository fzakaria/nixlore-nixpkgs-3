From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Sat, 05 Dec 2026 20:22:39 +0000
Message-ID: <595660.rc4813154252@nixpkgs.nixlore.dev>
In-Reply-To: <595660.rc4788568410@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.rc4788568410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4813154252
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202239.-SVFtykhdMXZiCxlgZQpXYlM73gvTFUw12x7xlzSzOQ@z>

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -788,9 +788,29 @@ Additionally, the following optional arguments can be given:
> [...]
> +  }
> +  ```
> +  :::
> +
>  *`postFetch`* (String)
>  
> -: Shell code executed after the repository has been fetched successfully.
> +: Shell code executed after the repository has been fetched successfully and immediately before the output hash is calculated.

No, this isn't right: `postCheckout` is run before the `.git` directory is deleted or made (kinda, vaguely) deterministic, `postFetch` is run after that happens but before the FOD hash is calculated.

Specifically, `postFetch` is run in [`builder.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/builder.sh) after `nix-prefetch-git` has finished, while `postCheckout` gets set as the environment variable `NIX_PREFETCH_GIT_CHECKOUT_HOOK` and run within `nix-prefetch-git`:

https://github.com/NixOS/nixpkgs/blob/a0235b86366731230ca6e4b4f91f99556900fece/pkgs/build-support/fetchgit/nix-prefetch-git#L387-L395
