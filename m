From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: 2.02 -> 2.1.0
Date: Mon, 05 Feb 2018 14:03:41 +0000
Message-ID: <34625.rc165979371@nixpkgs.nixlore.dev>
In-Reply-To: <34625.rc165976131@nixpkgs.nixlore.dev>
References: <34625@nixpkgs.nixlore.dev> <34625.rc165976131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34625#discussion_r165979371
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -1,19 +1,23 @@
> [...]
>    };
>  
>    buildInputs =
> -    [ ncurses ] ++
> +    [ ncurses python ] ++
>      lib.optionals stdenv.isDarwin [ IOKit ];
>  
> +  patchPhase = ''

Yes, either is fine. I always tend to use `prePatch`. You should usually not touch the `patchPhase` unless really required. If we ever need the standard `patches` attribute with this derivation not having to rename other attributes would be great :-)
