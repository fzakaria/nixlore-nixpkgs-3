From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heatseeker: 1.5.1 -> 1.7.1
Date: Wed, 19 Feb 2020 22:56:18 +0000
Message-ID: <80539.rc381595362@nixpkgs.nixlore.dev>
In-Reply-To: <80539.patch.1281ae3613ea@nixpkgs.nixlore.dev>
References: <80539@nixpkgs.nixlore.dev> <80539.patch.1281ae3613ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80539#discussion_r381595362
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heatseeker/default.nix b/pkgs/tools/misc/heatseeker/default.nix
> @@ -1,28 +1,34 @@
> [...]
> -  legacyCargoFetcher = true;
> +  buildDepends = [ coreutils ];
>  
> -  cargoSha256 = "0m3sxbz1iii31s30cnv1970i1mwfhl6gm19k8wv0n7zji30ayx07";
> +  patchPhase = ''
> +    # https://github.com/rschmitt/heatseeker/issues/42
> +    # I've suggested using `/usr/bin/env stty`, but doing that isn't quite as simple
> +    # as a substitution, and this works since we have the path to coreutils stty.

I'd move the comment out of the patchPhase so it isn't exposed to the builder and part of the hash (e.g., put the comment on line 17).  As it stands, a change to the comment will cause a hash change and rebuild of the package.
