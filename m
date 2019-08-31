From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Remove some pack file non-determinism
Date: Sat, 31 Aug 2019 03:59:40 +0000
Message-ID: <67805.rc319710332@nixpkgs.nixlore.dev>
In-Reply-To: <67805.rc319704611@nixpkgs.nixlore.dev>
References: <67805@nixpkgs.nixlore.dev> <67805.rc319704611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67805#discussion_r319710332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -265,7 +265,9 @@ make_deterministic_repo(){
>      rm -f .git/config
>  
>      # Garbage collect unreferenced objects.
> -    git gc --prune=all
> +    # Note: --keep-largest-pack prevents non-deterministic ordering of packs
> +    #   listed in .git/objects/info/packs by only using a single pack
> +    git gc --prune=all --keep-largest-pack

You seem to be more confident in this area than I am. Maybe someone else will have a more informed opinion than me :)
