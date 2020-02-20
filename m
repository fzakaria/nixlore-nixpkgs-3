From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heatseeker: 1.5.1 -> 1.7.1
Date: Thu, 20 Feb 2020 11:14:59 +0000
Message-ID: <80539.rc381935470@nixpkgs.nixlore.dev>
In-Reply-To: <80539.rc381595362@nixpkgs.nixlore.dev>
References: <80539@nixpkgs.nixlore.dev> <80539.rc381595362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80539#discussion_r381935470
X-GitHub-Login: michaelpj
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

I don't expect that to happen much, but thanks for the tip!
